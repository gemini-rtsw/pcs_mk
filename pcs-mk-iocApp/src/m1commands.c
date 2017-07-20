/*
*   FILENAME
*   m1commands.c
*
*   Author:		Andy Foster
*   Original Date:	16/09/96
*
*   This file contains the functions which are
*   called from the associated CAD record whenever
*   that record processes (i.e. when a command enters
*   the M1 system).
*
*   FUNCTION NAME(S)
*   testCAD
*   initCAD
*   resetCAD
*   debugCAD
*   simulateCAD
*   thermalCAD
*   supportsCAD
*   read_lutCAD
*   bulktempCAD
*   figureCAD
*   definitionCAD
*   parkCAD
*   zerodemandsCAD
*   modeCAD
*   elev_sourceCAD
*
*/
#include <epicsStdlib.h>
#include <epicsStdioRedirect.h>
#include <epicsExport.h>
#include <registryFunction.h>
#include <string.h>
#include <iocsh.h> 
#include <math.h>
#include <time.h>
#include <epicsPrint.h>
#include <epicsTime.h>
#include <db_access.h>
#include <caeventmask.h>
#include <epicsAssert.h>

#include <math.h>
#include <time.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <ctype.h>

#include <dbDefs.h>
#include <dbEvent.h>
#include <cadRecord.h>
#include <dbCommon.h>
#include <recSup.h>
#include <cad.h>

#include "m1commands.h"
#include "aoCalc.h"
#include "luts.h"
#include "pssControl.h"
#include "debugLib.h"
#include "m1Interlocks.h"


#define MAX_TIMES 4
#define MAX_LOOPS 10

#define DEBUG 0
int commandsDebug = 0;

/* String tables for symbolic constants */

LOCAL const char *debugStrings[] = {
    "NONE",	/* No debug information printed */
    "MIN",	/* Minimal debug info printed, limited effect on speed */
    "FULL",	/* All debuging info printed */
    NULL
};

LOCAL const char *simulateStrings[] = {
    "NONE",	/* No simulation */
    "VSM",	/* Minimal operation, commands respond */
    "FAST",	/* Fast simulation */
    "FULL",	/* Full simulation, realistic responses */
    NULL
};

LOCAL const char *onOffStrings[] = {
    "OFF", 	/* OFF */
    "ON", 	/* ON */
    NULL
};

LOCAL const char *supportsStrings[] = {
    "APSS", 	/* APSS */
    "ACTIVE", 	/* ACTIVE */
    "PASSIVE", 	/* PASSIVE */
    NULL
};

LOCAL const char *zeroDmdStrings[] = {
    "FIGURE",		/* FIG */
    "DEFINITION",	/* DEFN */
    NULL
};

LOCAL const char *parkStrings[] = {
    "PARK", 	/* PARK */
    "UNPARK", 	/* UNPARK */
    NULL
};

LOCAL const char *modeStrings[] = {
    "3ZONE", 	/* ZTHREE */
    "6ZONE", 	/* ZSIX */
    NULL
};

LOCAL const char *elevStrings[] = {
    "PCS", 	/* PCS */
    "MCS", 	/* MCS */
    NULL
};


/* Park & Supports commands Allowed variables */

int apssAllowed;
int aosAllowed;
int pssAllowed;
int parkAllowed;

/* Variables for limits of range of mirror movement for definition command */
/* These are set by database records					   */
double xRotMin;		/* Rotation about X */
double xRotMax;
double yRotMin;		/* Rotation about Y */
double yRotMax;
double zRotMin;		/* Rotation about Z */
double zRotMax;
double xDspMin;		/* X Displacement   */
double xDspMax;
double yDspMin;		/* Y Displacement   */
double yDspMax;
double zDspMin;		/* Z Displacement   */
double zDspMax;


/********************************************************************
 *+
 * Routine name:
 *	tblIndex
 *
 * Function:
 *	Matches a given string against a table of strings
 *	and returns the index of the matching entry, or -1 if not found.
 *	String table ends with a NULL pointer (NB, not an empty string).
 *	It is assumed that there will be fewer than 50 possible strings, 
 *	to allow some kind of termination in case the NULL is omitted.
 *
 * Invocation:
 *	index = tblIndex (table, match);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) table  (char *[])  Table of strings to check against
 *	(>) match  (char *)    String to match
 *
 * Function value:
 *	index  (int)  Index number of matching string, or -1 if none.
 * 
 * External functions:
 *	strcmp  (string)  String comparison
 *
 *-
 */

int tblIndex(const char *table[], const char *match)
{
    int index;
 
    assert(table != NULL);
    assert(match != NULL);

    for (index = 0; table[index] != NULL; index++) {
        assert(index < 50);
  
        if (strcmp(table[index], match) == 0) {
            return index;
        }
    }
  
    /* No match found */
    return -1;
}


/********************************************************************
 *+
 * Routine name:
 *	cadRetString
 *
 * Function:
 *	Converts the cad return value into an ACCEPT or REJECT string
 *	in the given field of the CAD record, and signals the change
 *	of this field to the database (ie Channel Access).
 *
 * Invocation:
 *	cadRetString (pcad, pcad->vala, ret);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(>) ret                  (long)  Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 *
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 * 
 *-
 */
LOCAL void cadRetString(struct cadRecord *pcad, void *pfield, long ret)
{
    assert(ret == CAD_ACCEPT || ret == CAD_REJECT);
    if (ret == CAD_ACCEPT) {
	strcpy(pfield, "ACCEPTED");
    } else {
	strcpy(pfield, "REJECTED");
    }
    db_post_events(pcad, pfield, DBE_VALUE);
}


/********************************************************************
 *+
 * Routine name:
 *	cadCheckGIS
 *
 * Function:
 *	Checks GIS inputs
 *	and sets CAD record to reject all commands while the GIS input
 *	argument or the GISestop show Interlocked state.
 *
 * Invocation:
 *	if (cadCheckGIS(prec, ilock)) return CAD_REJECT;
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(>) ilock                (long)  Subsystem Interlock, or 0
 *
 * Function value:
 *	status  (int)   Combined Interlock status, one of
 *		FALSE  =>  No Interlocks
 *		TRUE   =>  Interlock set, abort command
 * 
 * External variables:
 *	(>) GISestop  (long)    Emergency Stop interlock status input.
 *
 * Prior requirements:
 *	.
 *
 * Deficiencies:
 *	.
 *
 *-
 */

LOCAL int cadCheckGIS(struct cadRecord *pcad, long ilock) {
    if (GISestop || ilock) {
	strncpy(pcad->mess, "Command Interlocked", MAX_STRING_SIZE);
    	cadRetString(pcad, pcad->vala, CAD_REJECT);
    	return TRUE;
    }
    return FALSE;
}


/********************************************************************
 *+
 * Routine name:
 *	testCAD
 *
 * Function:
 *	CAD subroutine for Test command
 *	which does nothing at the moment.
 *
 * Invocation:
 *	status = testCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	.
 *
 *-
 */
 
long testCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    double times[MAX_TIMES] = {.2, 1, 2, 10};
    int iloop, itime;
     epicsTimeStamp startTime, endTime;
     double elapsedTime;

    assert(pcad->ftva == DBF_STRING);
/*    if (cadCheckGIS(pcad, 0)) return CAD_REJECT; */

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	break;

    case menuDirectivePRESET:
	break;

    case menuDirectiveMARK:
        case menuDirectiveSTOP:
	break;
    case menuDirectiveSTART:
 
        printf("epicsThreadSleepQuantum=%f\n", epicsThreadSleepQuantum());
 
        for (itime=0; itime<MAX_TIMES; itime++) {
            epicsTimeGetCurrent(&startTime);
            for (iloop=0; iloop<MAX_LOOPS; iloop++) {
             epicsThreadSleep(times[itime]);
            }
            epicsTimeGetCurrent(&endTime);
            elapsedTime = epicsTimeDiffInSeconds(&endTime, &startTime);
            printf("Elapsed time to sleep for %f seconds %d times=%f\n",
                times[itime], MAX_LOOPS, elapsedTime);
        }


	break;


    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	initCAD
 *
 * Function:
 *	CAD subroutine for Init command
 *	which does nothing at the moment.
 *
 * Invocation:
 *	status = initCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	.
 *
 *-
 */
long initCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;

    assert(pcad->ftva == DBF_STRING);
    if (cadCheckGIS(pcad, 0)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	break;

    case menuDirectivePRESET:
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	rebootCAD
 *
 * Function:
 *	CAD subroutine for Reboot command
 *	which cuses the ioc to reboot.
 *
 * Invocation:
 *	status = rebootCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	.
 *
 *-
 */
long rebootCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;

    assert(pcad->ftva == DBF_STRING);
    if (cadCheckGIS(pcad, 0)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	break;

    case menuDirectivePRESET:
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	debugCAD
 *
 * Function:
 *	CAD subroutine for Debug command
 *	which switches the level of debuging information displayed.
 *
 * Invocation:
 *	status = debugCAD (pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  Debug CAD record
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, debug level
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  NONE=0, MIN=1, FULL=2
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long debugCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    if (cadCheckGIS(pcad, 0)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	/* Check Arg 1 (B) */
	index = tblIndex(debugStrings, pcad->b);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 1 = {NONE, MIN, FULL}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = index;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	simulateCAD
 *
 * Function:
 *	CAD subroutine for Simulate command
 *	which sets the simulation mode of the PCS.
 *
 * Invocation:
 *	status = simulateCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, NONE, VSM, FAST or FULL
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  NONE=0, VSM=1, FAST=2, FULL=3
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long simulateCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	/* Check Arg 1 (B) */
	index = tblIndex(simulateStrings, pcad->b);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 1 = {NONE, VSM, FAST, FULL}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = index;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	thermalCAD
 *
 * Function:
 *	CAD subroutine for Thermal command
 *	which turns the thermal management system on and off.
 *
 * Invocation:
 *	status = thermalCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, ON or OFF
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  OFF=0, ON=1
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long thermalCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    if (cadCheckGIS(pcad, GISthermal)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	/* Check Arg 1 (B) */
	index = tblIndex(onOffStrings, pcad->b);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 1 = {OFF, ON}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = index;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	supportsCAD
 *
 * Function:
 *	CAD subroutine for Supports command
 *	which turns the PSS, APSS and AOS supports systems on & off.
 *
 * Invocation:
 *	status = supportsCAD (pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  Supports CAD record
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, support system
 *	(>) pcad->c           (char [])  Input C, ON or OFF
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  APSS=0, ACTIVE=1, PASSIVE=2
 *	(<) pcad->valc         (long *)  OFF=0, ON=1
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */

long supportsCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;
    short allowed = 0;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    assert(pcad->ftvc == DBF_LONG);
    if (cadCheckGIS(pcad, GISquake || GISservice)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);

	*pcad->c = '\0';
	db_post_events(pcad, pcad->c, DBE_VALUE);

	*(long *) pcad->valc = 0;
	db_post_events(pcad, pcad->valc, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	/* Check Arg 1 (B) */
	index = tblIndex(supportsStrings, pcad->b);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 1 = {APSS, ACTIVE, PASSIVE}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = index;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	
	switch (index) {
	    case PASSIVE:
	    	allowed = pssAllowed;
		break;
	    case APSS:
	    	allowed = apssAllowed;
		break;
	    case ACTIVE:
	    	allowed = aosAllowed;
		break;
	    default:
	    	sprintf(pcad->mess, "PCS Bug (index=%d)\n",index);
		ret = CAD_REJECT;
		break;
	}

	/* Check Arg 2 (C) */
	index = tblIndex(onOffStrings, pcad->c);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 2 = {OFF, ON}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valc = index;
	db_post_events(pcad, pcad->valc, DBE_VALUE);
	
	if ((index == ON) ? 
	    !(allowed & ALLOW_ON) : 
	    !(allowed & ALLOW_OFF)) {
	    
	    strncpy(pcad->mess, "Not allowed", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	}
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	read_lutCAD
 *
 * Function:
 *	CAD subroutine for read_lut command
 *	which reads a control system Look-Up-Table from a given file.
 *
 *	N.B. Opening a file or checking for ones existence must be 
 *	done in a separate task started from menuDirectiveSTART. It takes too 
 *	long to do file I/O from record processing, so we accept the 
 *	file pathname without checking here.
 *
 * Invocation:
 *	status = read_lutCAD (pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  read_lut CAD record
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, LUT identifier
 *	(>) pcad->c           (char [])  Input C, Path to LUT file
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  identifier index
 *	(<) pcad->valc         (long *)  LUT file path
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in gem3 CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */

long read_lutCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int lutId;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    assert(pcad->ftvc == DBF_STRING);
    if (cadCheckGIS(pcad, 0)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);

	*pcad->c = '\0';
	db_post_events(pcad, pcad->c, DBE_VALUE);

	*(char *) pcad->valc = '\0';
	db_post_events(pcad, pcad->valc, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	/* Check Arg 1 (B) */
	lutId = lutIndex(pcad->b);
	if (lutId < 0) {
	    strncpy(pcad->mess, "Unknown LUT Identifier", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = lutId;
	db_post_events(pcad, pcad->valb, DBE_VALUE);

	/* Check Arg 2 (C) */
	if ((pcad->c[0] == '\0') ||
	    strlen(pcad->c) > MAX_STRING_SIZE) {
	    strncpy(pcad->mess, "Bad Pathname", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	strncpy(pcad->valc, pcad->c, MAX_STRING_SIZE);
	db_post_events(pcad, pcad->valc, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	bulktempCAD
 *
 * Function:
 *	CAD subroutine for Bulktemp command
 *	which sets the time and temperature for the Mirror Cell 
 *	thermal management subsystem.  Thermal control must be switched 
 *	on for this command to be accepted.
 *
 * Invocation:
 *	status = bulktempCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, Target temperature in Celcius
 *	(>) pcad->c           (char [])  Input C, Offset with surf heat on
 *	(>) pcad->d           (char [])  Input D, Offset with surf heat off
 *	(>) pcad->e           (char [])  Input E, Surface heating target Temp 
 *	(>) pcad->f           (char [])  State of TMS, On or Off 
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (double *)  Bulk Target temperature in Celcius
 *	(<) pcad->valc         (double *)  Offset with surf heat on
 *	(<) pcad->vald         (double *)  Offset with surf heat off
 *	(<) pcad->vale         (double *)  Surface heating target Temp
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long bulktempCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int i;
    char *cptr;
    void **vptr;
    double local;

    assert(pcad->ftva == DBF_STRING);
/*     assert(pcad->ftvb == DBF_DOUBLE);
    assert(pcad->ftvc == DBF_DOUBLE);
    assert(pcad->ftvd == DBF_DOUBLE);
    assert(pcad->ftve == DBF_DOUBLE); */

    if (cadCheckGIS(pcad, GISthermal || GISsurfHeat)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	cptr = pcad->b;
	vptr = &pcad->valb;
	for (i = 0; i < BULK_PARAMS; i++, vptr++, cptr += MAX_STRING_SIZE) {
	    strcpy(cptr, "0.0");
	    db_post_events(pcad, cptr, DBE_VALUE);

	    *(double *) (*vptr) = 0.0;
	    db_post_events(pcad, *vptr, DBE_VALUE);
	}
	break;

    case menuDirectivePRESET:
	if (atoi(pcad->f) == 0) {
	    strncpy(pcad->mess, "Thermal Control not switched ON", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	if (check_numeric(pcad->b)) {
	    strncpy(pcad->mess, "Temperature not numeric", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	local = strtod(pcad->b, NULL);
	if (local < TLOWER || local > TUPPER) {
	    strncpy(pcad->mess, "Temperature out of range", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(double *) pcad->valb = local;
	db_post_events(pcad, pcad->valb, DBE_VALUE);

	if (check_numeric(pcad->c)) {
	    strncpy(pcad->mess, "Surface heating offset not numeric", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	local = strtod(pcad->c, NULL);
	if (local < OFFSET_MIN || local > OFFSET_MAX) {
	    strncpy(pcad->mess, "Surface heating offset out of range", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	local = strtod(pcad->c, NULL);
	if (local != 0) {
	    strncpy(pcad->mess, "Surface heating not implemented", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(double *) pcad->valc = local;
	db_post_events(pcad, pcad->valc, DBE_VALUE);

	if (check_numeric(pcad->d)) {
	    strncpy(pcad->mess, "Offset not numeric", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	local = strtod(pcad->d, NULL);
	if (local < OFFSET_MIN || local > OFFSET_MAX) {
	    strncpy(pcad->mess, "offset out of range", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(double *) pcad->vald = local;
	db_post_events(pcad, pcad->vald, DBE_VALUE);

	if (check_numeric(pcad->e)) {
	    strncpy(pcad->mess, "Surface demand not numeric", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	local = strtod(pcad->e, NULL);
	if (local < SURFACE_MIN || local > SURFACE_MAX) {
	    strncpy(pcad->mess, "Surface demand out of range", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	local = strtod(pcad->e, NULL);
	if (local != 0) {
	    strncpy(pcad->mess, "Surface heating not implemented", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
		*(double *) pcad->vale = local;
	db_post_events(pcad, pcad->valc, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	figureCAD
 *
 * Function:
 *	CAD subroutine for Figure command
 *	which applies an additional Zernike polynomial to the mirror
 *	figure.  Rejected if Active optics subsystem is not ON.
 *
 * Invocation:
 *	status = figureCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad              (struct cadRecord *)  Figure CAD record
 *	(>) pcad->dir         (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, Coefficient Z4
 *	(>) pcad->c           (char [])  Input C, Coefficient Z5
 *	(>) pcad->d           (char [])  Input D, Coefficient Z8
 *	(>) pcad->e           (char [])  Input E, Coefficient Z9
 *	(>) pcad->f           (char [])  Input F, Coefficient Z10
 *	(>) pcad->g           (char [])  Input G, Coefficient Z11
 *	(>) pcad->h           (char [])  Input H, Coefficient Z12
 *	(>) pcad->i           (char [])  Input I, Coefficient Z13
 *	(>) pcad->j           (char [])  Input J, Coefficient Z14
 *	(>) pcad->k           (char [])  Input K, Coefficient Z15
 *	(>) pcad->l           (char [])  Input L, Coefficient Z16
 *	(>) pcad->m           (char [])  Input M, Coefficient Z17
 *	(>) pcad->n           (char [])  Input N, Coefficient Z18
 *	(>) pcad->o           (char [])  Input O, Coefficient Z19
 *	(>) pcad->p           (char [])  Active optics ON/OFF state
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala        (char *)  ACCEPT or REJECT
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 *
 * External variables:
 *	(<) pZernikes  (double *)  New Zernike coefficients.
 *	(<) pZernikeSum  (double *)  New sum of Zernike coefficients.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long figureCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int i;
    char *cptr;
    void **vptr;
    double *zptr;
    double *zsptr;
    double local;

    assert(pcad->ftva == DBF_STRING);
/*     assert(pcad->ftvb == DBF_DOUBLE);
    assert(pcad->ftvc == DBF_DOUBLE);
    assert(pcad->ftvd == DBF_DOUBLE);
    assert(pcad->ftve == DBF_DOUBLE);
    assert(pcad->ftvf == DBF_DOUBLE);
    assert(pcad->ftvg == DBF_DOUBLE);
    assert(pcad->ftvh == DBF_DOUBLE);
    assert(pcad->ftvi == DBF_DOUBLE);
    assert(pcad->ftvj == DBF_DOUBLE);
    assert(pcad->ftvk == DBF_DOUBLE);
    assert(pcad->ftvl == DBF_DOUBLE);
    assert(pcad->ftvm == DBF_DOUBLE);
    assert(pcad->ftvn == DBF_DOUBLE);
    assert(pcad->ftvo == DBF_DOUBLE); */
    if (cadCheckGIS(pcad, GISquake || GISservice)) return CAD_REJECT;
    
    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	cptr = pcad->b;
	vptr = &pcad->valb;
	for (i = 0; i < AO_NUM_ZERNIKES;
	     i++, vptr++, cptr += MAX_STRING_SIZE) {
	    strcpy(cptr, "0.0");
	    db_post_events(pcad, cptr, DBE_VALUE);

	    *(double *) (*vptr) = 0.0;
	    db_post_events(pcad, *vptr, DBE_VALUE);
	}
	break;

    case menuDirectivePRESET:
	if (strcmp(pcad->p, "ON") != 0) {
	    strncpy(pcad->mess, "Active Supports not ON", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	cptr = pcad->b;
	vptr = &pcad->valb;
	zptr = pZernikes;
	zsptr = pZernikeSum;
	for (i = 0; i < AO_NUM_ZERNIKES;
	     i++, vptr++, cptr += MAX_STRING_SIZE) {
	    if (check_numeric(cptr)) {
		strncpy(pcad->mess, "Argument not numeric", MAX_STRING_SIZE);
		ret = CAD_REJECT;
		break;
	    }
	    local = strtod(cptr, NULL);
	    if (local < ZMIN || local > ZMAX) {
		strncpy(pcad->mess, "Argument out of range", MAX_STRING_SIZE);
		ret = CAD_REJECT;
		break;
	    }
	    *(double *) (*vptr) = local;
	    db_post_events(pcad, *vptr, DBE_VALUE);
	    
	    *zptr++ = local;
	    *zsptr++ += local;
	}
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	definitionCADini
 *
 * Function:
 *	subroutine to initialise Definition CAD
 *	which sets all demands to zero
 *
 * Invocation:
 *	status = definitionCADini(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
*	(>) pcad->b           (char [])  Input B, Rotation about X-axis
 *	(>) pcad->c           (char [])  Input C, Rotation about Y-axis
 *	(>) pcad->d           (char [])  Input D, Rotation about Z-axis
 *	(>) pcad->e           (char [])  Input E, Displacement along X-axis
 *	(>) pcad->f           (char [])  Input F, Displacement along Y-axis
 *	(>) pcad->g           (char [])  Input G, Displacement along Z-axis
 *	(<) pcad->valb         (double *)  X rotation
 *	(<) pcad->valc         (double *)  Y rotation
 *	(<) pcad->vald         (double *)  Z rotation
 *	(<) pcad->vale         (double *)  X displacement
 *	(<) pcad->valf         (double *)  Y displacement
 *	(<) pcad->valg         (double *)  Z displacement
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long definitionCADini(struct cadRecord *pcad)
{
    int i;
    long ret = CAD_ACCEPT;
    char *cptr;
    void **vptr;

    cptr = pcad->b;
    vptr = &pcad->valb;
    for (i = 0; i < DEF_PARAMS; i++, vptr++, cptr += MAX_STRING_SIZE) {
    	strcpy(cptr, "0.0");
    	db_post_events(pcad, cptr, DBE_VALUE);

    	*(double *) (*vptr) = 0.0;
    	db_post_events(pcad, *vptr, DBE_VALUE);
    }
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	definitionCAD
 *
 * Function:
 *	CAD subroutine for Definition command
 *	which adjusts the mirror position and rotation.
 *
 * Invocation:
 *	status = definitionCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, Rotation about X-axis
 *	(>) pcad->c           (char [])  Input C, Rotation about Y-axis
 *	(>) pcad->d           (char [])  Input D, Rotation about Z-axis
 *	(>) pcad->e           (char [])  Input E, Displacement along X-axis
 *	(>) pcad->f           (char [])  Input F, Displacement along Y-axis
 *	(>) pcad->g           (char [])  Input G, Displacement along Z-axis
 *	(>) pcad->i           (char [])  Input I, PSS On/Off state
 *	(>) pcad->j           (char [])  Input J, Position demand source
 *	(>) pcad->k           (char [])  Input K, Volume demand source
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (double *)  X rotation
 *	(<) pcad->valc         (double *)  Y rotation
 *	(<) pcad->vald         (double *)  Z rotation
 *	(<) pcad->vale         (double *)  X displacement
 *	(<) pcad->valf         (double *)  Y displacement
 *	(<) pcad->valg         (double *)  Z displacement
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long definitionCAD(struct cadRecord *pcad)
{
    int i;
    long ret = CAD_ACCEPT;
    char *cptr;
    void **vptr;
    double local, RxDmd, RyDmd, TzDmd, sum, edgeDisplacement;
    double xDisplacement, yDisplacement;
    double position[6];		/* used to hold current M1 position */
    double definitionMin[6];	/* Minimum limits on movement range */
    double definitionMax[6];	/* Maximum limits on movement range */
    
    if (cadCheckGIS(pcad, GISquake || GISservice)) return CAD_REJECT;  

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	cptr = pcad->b;
	vptr = &pcad->valb;
	for (i = 0; i < DEF_PARAMS; i++, vptr++, cptr += MAX_STRING_SIZE) {
	    strcpy(cptr, "0.0");
	    db_post_events(pcad, cptr, DBE_VALUE);

	    *(double *) (*vptr) = 0.0;
	    db_post_events(pcad, *vptr, DBE_VALUE);
	}
	break;

    case menuDirectivePRESET:
 	if (strcmp(pcad->i, "ON") != 0) {
	    strncpy(pcad->mess, "Passive Supports not ON", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	if (strcmp(pcad->j, "Operating") != 0) {
	    strncpy(pcad->mess, "Position demand not 'Operating'", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	if (strcmp(pcad->k, "Position") != 0) {
	    strncpy(pcad->mess, "Volume demand not 'Position'", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	} 
 	/* Check that demanded tip and tilt will not cause edge of M1	*/
	/* to hit anything.					    	*/
	/* Calculate displacement of the highest and lowest point     	*/
	/* of the edge of the mirror from the z plane (hight).	      	*/

	cptr = pcad->b;			/* Get new demands (deltas )	*/
	RxDmd = strtod(cptr, NULL);
	cptr = pcad->c;
	RyDmd = strtod(cptr, NULL);
	cptr = pcad->g;
	TzDmd = strtod(cptr, NULL);
	
	RxDmd += pssPosnRx;		/* Add new demands to current 	*/
	RyDmd += pssPosnRy;		/* position			*/
	TzDmd += pssPosnTz;		

        if(commandsDebug)
           printf("\nDefn cmd: Demands, Rx = %f, Ry = %f", RxDmd, RyDmd );

	/* Calculate the hight displacement at the edge of M1 on the 	*/
	/* X and Y axis. Rx & Ry demands are in mrads			*/
	xDisplacement = sin(RxDmd/1000) * M1RADIUS;	
	yDisplacement = sin(RyDmd/1000) * M1RADIUS;	

	/* calc biggest displacement at outer circumference of M1	*/	
	sum = fabs(xDisplacement * xDisplacement + 
	           yDisplacement * yDisplacement);	/* x^2 + y^2 */
 
        if(commandsDebug)
        {
           printf("\nDefn cmd: Demanded displacement at X edge = %f", xDisplacement);
           printf("\nDefn cmd: Demanded displacement at y edge = %f", yDisplacement);
           printf("\nDefn cmd: Largest demanded displacement at edge = %f",sum);
           printf("\nDefn cmd: Range of Tz : Max = %f, Min %f\n", zDspMax
           ,zDspMin);
        }

	if (sum > 0 ) {			/* do we have any tip or tilt ? */
	   edgeDisplacement = sqrt(sum) ;
	   if ((TzDmd + edgeDisplacement > zDspMax) ||
	       (TzDmd - edgeDisplacement < zDspMin)) {
	        strncpy(pcad->mess, "Rx or Ry Demand exceeds available range", MAX_STRING_SIZE);
		ret = CAD_REJECT;
		break;
	   }
	}
	/* check all demands are within allowable range */
	/* put current positions and limits into arrays to simplify checking */
	position[0] = pssPosnRx;
	position[1] = pssPosnRy;
	position[2] = pssPosnRz;
	position[3] = pssPosnTx;
	position[4] = pssPosnTy;
	position[5] = pssPosnTz;

        definitionMin[0] = xRotMin;
        printf("\n **** definitionMin[0]= %f   xRotMin = %f \n",definitionMin[0], xRotMin);
        definitionMin[1] = yRotMin;
        printf("\n **** definitionMin[1]= %f   yRotMin = %f \n",definitionMin[1], yRotMin);
        definitionMin[2] = zRotMin;
        printf("\n **** definitionMin[2]= %f   zRotMin = %f \n",definitionMin[2], zRotMin);
        definitionMin[3] = xDspMin;
        printf("\n **** definitionMin[3]= %f   xDspMin = %f \n",definitionMin[3], xDspMin);
        definitionMin[4] = yDspMin;
        printf("\n **** definitionMin[4]= %f   yDspMin = %f \n",definitionMin[4], yDspMin);
        definitionMin[5] = zDspMin;
        printf("\n **** definitionMin[5]= %f   zDspMin = %f \n",definitionMin[5], zDspMin);

        definitionMax[0] = xRotMax;
        printf("\n **** definitionMax[0]= %f   xRotMax = %f \n",definitionMax[0], xRotMax);
        definitionMax[1] = yRotMax;
        printf("\n **** definitionMax[1]= %f   yRotMax = %f \n",definitionMax[1], yRotMax);
        definitionMax[2] = zRotMax;
        printf("\n **** definitionMax[2]= %f   zRotMax = %f \n",definitionMax[2], zRotMax);
        definitionMax[3] = xDspMax;
        printf("\n **** definitionMax[3]= %f   xDspMax = %f \n",definitionMax[3], xDspMax);
        definitionMax[4] = yDspMax;
        printf("\n **** definitionMax[4]= %f   yDspMax = %f \n",definitionMax[4], yDspMax);
        definitionMax[5] = zDspMax;
        printf("\n **** definitionMax[5]= %f   zDspMax = %f \n",definitionMax[5], zDspMax);

	cptr = pcad->b;
	vptr = &pcad->valb;	

        for (i = 0; i < DEF_PARAMS; i++, vptr++, cptr += MAX_STRING_SIZE) {
	    if (check_numeric(cptr)) {
		strncpy(pcad->mess, "Argument not numeric", MAX_STRING_SIZE);
		ret = CAD_REJECT;
		break;
	    }
	    local = strtod(cptr, NULL);
	    if ((local + position[i]) < definitionMin[i] || 
	        (local + position[i]) > definitionMax[i]) {
		strncpy(pcad->mess, "Demand exceeds available range", MAX_STRING_SIZE);
		if(commandsDebug)
		    printf("\nDefn cmd: Demand %d = %f, allowed - max = %f, min = %f\n",
		           i, local + position[i], definitionMax[i],
		           definitionMin[i]);  
		ret = CAD_REJECT;
		break;
	    }

	    *(double *) (*vptr) = local;
	    db_post_events(pcad, *vptr, DBE_VALUE);
	}
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	parkCAD
 *
 * Function:
 *	CAD subroutine for Park command
 *	which parks and unparks the mirror.
 *
 * Invocation:
 *	status = parkCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, PARK or UNPARK
 *	(>) pcad->c           (char [])  Zenith Angle in degrees
 *	(>) pcad->d           (char [])  parkAlarm (Ok or something else)
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  PARK=0, UNPARK=1
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long parkCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;
    double zenithAngle;
    char *endd;
    
    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    
    if (cadCheckGIS(pcad, GISquake || GISservice)) return CAD_REJECT;
    
   switch (pcad->dir) {
      case menuDirectiveCLEAR:
         *pcad->b = '\0';
         db_post_events(pcad, pcad->b, DBE_VALUE);
         *(long *) pcad->valb = 0;
         db_post_events(pcad, pcad->valb, DBE_VALUE);
         break;
   case menuDirectivePRESET:
      /* Ensure we're within 2 degrees of Zenith */
      zenithAngle = strtod(pcad->c,&endd);
      if ((endd == pcad->c) || (zenithAngle > POS_ZENITH_TOLERANCE) || (zenithAngle < NEG_ZENITH_TOLERANCE) ) {
         strncpy(pcad->mess, "Zenith distance too great", MAX_STRING_SIZE);
         ret = CAD_REJECT;
         break;
         }
      /* Check Arg 1 (B) */
      index = tblIndex(parkStrings, pcad->b);
      if (index < 0) {
         strncpy(pcad->mess, "Arg 1 = {PARK, UNPARK}", MAX_STRING_SIZE);
         ret = CAD_REJECT;
         break;
         }
      *(long *) pcad->valb = index;
      db_post_events(pcad, pcad->valb, DBE_VALUE);
      /* Don't allow an UNPARK if parkAlarm is set */
      if ((index == UNPARK) && strcmp(pcad->d, "Ok")) {
         strncpy(pcad->mess, "Park Alarm set", MAX_STRING_SIZE);
         ret = CAD_REJECT;
         break;
         }
      if ((index == UNPARK) ? !(parkAllowed & ALLOW_UNPARK) : !(parkAllowed & ALLOW_PARK)) {
         strncpy(pcad->mess, "Not allowed", MAX_STRING_SIZE);
         ret = CAD_REJECT;
         }
      break;
   case menuDirectiveMARK:
   case menuDirectiveSTART:
   case menuDirectiveSTOP:
      break;

   default:
      strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
      ret = CAD_REJECT;
      break;
      }
   cadRetString(pcad, pcad->vala, ret);
   return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	zerodemandsCAD
 *
 * Function:
 *	CAD subroutine for Zerodemands command
 *	which resets the integrated figure or definition values.
 *
 * Invocation:
 *	status = zerodemandsCAD (pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  Supports CAD record
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, FIGURE or DEFINITION
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  FIG=0, DEFN=1
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */

long zerodemandsCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    if (cadCheckGIS(pcad, GISquake || GISservice)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	index = tblIndex(zeroDmdStrings, pcad->b);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 1 = {FIGURE, DEFINITION}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = index;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	modeCAD
 *
 * Function:
 *	CAD subroutine for Mode command
 *	which selects betwen 3-zone and 6-zone passive supports.
 *
 * Invocation:
 *	status = modeCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, 3ZONE or 6ZONE
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  3ZONE=0, 6ZONE=1
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long modeCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    if (cadCheckGIS(pcad, GISquake || GISservice)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	index = tblIndex(modeStrings, pcad->b);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 1 = {3ZONE, 6ZONE}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = index;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	elev_sourceCAD
 *
 * Function:
 *	CAD subroutine for Elev_source command
 *	which indicates where to obtain the current telescope 
 *	elevation angle from.
 *
 * Invocation:
 *	status = elev_sourceCAD(pcad);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pcad   (struct cadRecord *)  CAD record instance
 *	(>) pcad->dir  (unsigned short)  CAD Directive, one of:
 *		menuDirectiveCLEAR  => Clear inputs
 *		menuDirectivePRESET => Check input values
 *		menuDirectiveMARK   => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTART  => Ignored, returns CAD_ACCEPT
 *		menuDirectiveSTOP   => Ignored, returns CAD_ACCEPT
 *	(>) pcad->b           (char [])  Input B, PCS or MCS
 *	(<) pcad->mess        (char [])  Error message text
 *	(<) pcad->vala         (char *)  ACCEPT or REJECT
 *	(<) pcad->valb         (long *)  PCS=0, MCS=1
 *
 * Function value:
 *	status  (long)    Command status, one of:
 *		CAD_ACCEPT  =>  Command Ok
 *		CAD_REJECT  =>  Command rejected.
 * 
 * Deficiencies:
 *	Compensates for deficiencies in CAD record processing by
 *	calling db_post_events for fields it changes.
 *
 *-
 */
long elev_sourceCAD(struct cadRecord *pcad)
{
    long ret = CAD_ACCEPT;
    int index;

    assert(pcad->ftva == DBF_STRING);
    assert(pcad->ftvb == DBF_LONG);
    if (cadCheckGIS(pcad, GISquake || GISservice)) return CAD_REJECT;

    switch (pcad->dir) {
    case menuDirectiveCLEAR:
	*pcad->b = '\0';
	db_post_events(pcad, pcad->b, DBE_VALUE);

	*(long *) pcad->valb = 0;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectivePRESET:
	index = tblIndex(elevStrings, pcad->b);
	if (index < 0) {
	    strncpy(pcad->mess, "Arg 1 = {PCS, MCS}", MAX_STRING_SIZE);
	    ret = CAD_REJECT;
	    break;
	}
	*(long *) pcad->valb = index;
	db_post_events(pcad, pcad->valb, DBE_VALUE);
	break;

    case menuDirectiveMARK:
    case menuDirectiveSTART:
    case menuDirectiveSTOP:
	break;

    default:
	strncpy(pcad->mess, "Unknown CAD directive", MAX_STRING_SIZE);
	ret = CAD_REJECT;
	break;
    }
    cadRetString(pcad, pcad->vala, ret);
    return ret;
}


/********************************************************************
 *+
 * Routine name:
 *	check_numeric
 *
 * Function:
 *	Checks for a legal numeric string
 *	in its input parameter.
 *
 * Invocation:
 *	status = check_numeric (string);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) string  (char *)    String to check
 *
 * Function value:
 *	status  (long)    Description, one of the values:
 *		OK     =>  Ok
 *		ERROR  =>  Not a legal number
 * 
 * External functions:
 *	strtod  (stdlib)    Decimal conversion.
 *	isspace (ctype)     Whitespace testing.
 *
 * Deficiencies:
 *	.
 *
 *-
 */
long check_numeric(char *buf)
{
    char *chk;

    /* Skip leading spaces */
    while (isspace((int)*buf))
	buf++;

    /* Try to convert to double */
    (void) strtod(buf, &chk);

    /* Not numeric if pointers identical */
    if (buf == chk)
	return 1;

    /* Skip trailing spaces */
    while (isspace((int)*chk))
	chk++;

    /* Ok if nothing left */
    if (*chk == '\0')
	return 0;

    /* Otherwise not numeric */
    return 1;
}
epicsRegisterFunction(rebootCAD);
epicsRegisterFunction(bulktempCAD);
epicsRegisterFunction(definitionCAD);
epicsRegisterFunction(supportsCAD);
epicsRegisterFunction(thermalCAD);
epicsRegisterFunction(simulateCAD);
epicsRegisterFunction(figureCAD);
epicsRegisterFunction(initCAD);
epicsRegisterFunction(read_lutCAD);
epicsRegisterFunction(parkCAD);
epicsRegisterFunction(zerodemandsCAD);
epicsRegisterFunction(modeCAD);
epicsRegisterFunction(testCAD);
epicsRegisterFunction(elev_sourceCAD);
epicsRegisterFunction(debugCAD);
epicsRegisterFunction(definitionCADini);
