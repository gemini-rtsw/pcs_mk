program aoControl

%%static struct {void *v; char *c;} rcsid = {&rcsid, "$Id: aoControl.st,v 1.3 2001/09/07 22:10:01 mbec Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	aoControl.stpp
 *
 * Description:
 *	A state program that turns the aO valves and the aO control 
 *	loop on and off. This cannot be implemented within the database 
 *	because of the need to call blocking I/O functions and pvload.
 *
 * See Also:
 *	aos.sch
 *
 *-
 *
 */
 /* *INDENT-OFF */
/*
 *
 * $Log: aoControl.st,v $
 * Revision 1.3  2001/09/07 22:10:01  mbec
 * checking in 3.13
 *
 * Revision 1.1  2001/09/04 20:30:46  mbec
 * *** empty log message ***
 *
 * Revision 1.6  2001/02/26 19:23:02  mbec
 * added gemlogmsg
 * unpark sequence does an inflate from start
 *
 * Revision 1.5  1999/12/13 21:40:32  jmaclean
 * Modified for ppc architecture. Included stdlib.h
 *
 * Revision 1.4  1999/05/12 03:16:04  jmaclean
 * Modified for re-implementation of PARK
 *
 * Revision 1.3  1999/04/27 20:35:24  jmaclean
 * Selective loading of load cell offset corrections added
 *
 * Revision 1.2  1999/03/12 19:39:03  jmaclean
 * Boot state now writes to status string
 *
 * Revision 1.1  1999/01/26 00:05:20  jmaclean
 * Initial version. Switches Pneumatic valves on/off
 *
 *
 *
 ********************************************************************/
 /* *INDENT-ON* */

/* Include Files */

%%#include <epicsStdlib.h>
%%#include <epicsStdioRedirect.h>
%%#include <epicsExport.h>
%%#include <registryFunction.h>
%%#include <iocsh.h> 
%%#include <string.h>
%%#include <math.h>
%%#include <ctype.h>

%%#include <epicsThread.h>
%%#include "matrixLib.h"
%%#include "luts.h"
%%#include "m1defines.h"
%%#include "gemLogMsg.h"


/* pvload isn't available in any header file.  See pvload.y */
%%extern int pvload(char *file, char *subst, int flags, int noAbort);


/* Declarations & Definitions */

/* Definitions for offset correction loading */
#define BOTH 	0
#define INPUT 	1
#define NONE 	2

/* Defines for preload monitoring */
#define NR_SECTORS 6
#define MIN_PRELOAD_PRESSURE 20		/* in psi */

/* Main aos on/off switch */
double aosOn;
assign aosOn to "{top}aosOn";
evflag triggered;
monitor aosOn;
sync aosOn triggered;

/* aos control loop on/off */
double aosLoop;
assign aosLoop to "{top}aosLoop";

/* Load offset corrections */
double loadOffsets;
assign loadOffsets to "{top}aos:loadOffsets";
monitor loadOffsets;

/* aos control status */
short aOstatus;
assign aOstatus to "{top}aos:ctrlStatus"; 
string mess;
assign mess to "{top}aos:ctrlStatusMsg";

/* Monitor Preloads to protect load cells */
short preloadError;
assign preloadError to "{top}aos:preloadStatus";
monitor preloadError;

/* Program variables */
string top;
int status;
string pcsConfFile;

/* State Sets */

ss aoCtrl {
    state boot {
    	when () {
    	    /* Processing to do at startup */
    	    efClear(triggered);
	    strcpy(top, "top=");
	    strcat(top, macValueGet("top"));
	    strcat(top, ",version=.");
	    strcpy(mess, "Initialised");
   	    pvPut(mess);
   	    aOstatus = AOS_OFF;
   	    pvPut(aOstatus);
    	    gemLogMsg(GEMLOG_DEBUG,"AOS - Initialised\n");
	} state off
    }
    
    state off {
    	when (efTest(triggered) && aosOn) {
    	   /* Lets turn these guys on */
    	   efClear(triggered);
   	   aOstatus = AOS_BUSY;
   	   pvPut(aOstatus);
	   strcpy(mess, "Reading File");
   	   pvPut(mess);
    	   gemLogMsg(GEMLOG_INFO,"AOS - Reading File\n");
	   } state turnOn

    	when (efTest(triggered) && !aosOn) {
           /* Nothing to do except clear flag, we're already off */
    	   efClear(triggered);
    	} state off
    }
    
    state turnOn {
    	when () {
    	   aosLoop = AOS_OFF;   /* make sure aos control loop is off first */
    	   pvPut(aosLoop);
    	   /* Load the pvload file that turns the valves on */
	   strcpy(mess, "Turning actuators on");
   	   pvPut(mess);
	   gemLogMsg(GEMLOG_INFO,"AOS - Turning actuators on\n");
	   strcpy(pcsConfFile, CONF_FILES_DIR);
	   strcat(pcsConfFile, "/pnuPidLoopsOn.data");
    	   status = pvload(pcsConfFile, top, 2, 1);
    	   if (status) {
	       strcpy(mess, "Error: reading parameter file");
   	       gemLogMsg(GEMLOG_ERR,"AOS - Error: reading parameter file\n");
		   aOstatus = AOS_ERROR;
    	   } 
    	   else {    /* aos is now on so put in the load cell offsets */
              if(loadOffsets == NONE) {  /* If no offsets are asked for */ 
           	 status = 0;		 /* there is nothing else to do */
              }
              else { 
           	 /* If we load ANY offsets we MUST always include */
           	 /* the inputs i.e. load cell records		  */
	   	 strcpy(mess, "Reading input offset File");
		 pvPut(mess);
         gemLogMsg(GEMLOG_INFO,"AOS - Reading input offset File\n");
		 strcpy(pcsConfFile, CONF_FILES_DIR);
		 strcat(pcsConfFile, "/pnuInputOffsets.data");
		 status = pvload(pcsConfFile, top, 2, 1);
       	   	 if (status) {
       	   	    /* something went wrong so bale out */
	    	    strcpy(mess, "Error: reading input offset file");
	    	 gemLogMsg(GEMLOG_ERR,"AOS - Error: reading input offset file\n");
			 } 
	    	 else {
	    	    if(loadOffsets == BOTH) {
	    	       /* we need to load the offsets in the output   */
	    	       /* records too. This is the 'normal' condition */
   	   	       strcpy(mess, "Reading output offset File");
   	   	       pvPut(mess);
			   gemLogMsg(GEMLOG_INFO,"AOS - Reading output offset File\n");
		       strcpy(pcsConfFile, CONF_FILES_DIR);
		       strcat(pcsConfFile, "/pnuOutputOffsets.data");
		       status = pvload(pcsConfFile, top, 2, 1);

       	   	       if (status) {
	    		  strcpy(mess, "Error: reading output offset file");
				  gemLogMsg(GEMLOG_ERR,"AOS - Error: reading output offset file\n");
	    	       } 
	    	    }
	    	 }
	      }
 	   }	       
	    	 
    	   if(status) {  /* something went wrong loading one of the files*/
  	       aOstatus = AOS_ERROR;
           }
           else{  /* Loading files went ok, so carry on the good work */
   	       aOstatus = AOS_ON;
	       strcpy(mess, "aO sub-system is ON");
		   gemLogMsg(GEMLOG_INFO,"AOS - sub-system is ON\n");
    	       aosLoop = AOS_ON; /* now we can turn loop on */
    	       pvPut(aosLoop);
    	   }
    	   /* wait for things to settle down and the pre-load pressure to */
    	   /* come up */
	   %%epicsThreadSleep(10.0); 
           pvPut(aOstatus);  /* Output status, whatever the outcome */
   	   pvPut(mess); 
    	} state on
    }

    state on {         
    	when (efTest(triggered) && !aosOn) {
    	   /* Lets turn these bad boys off */
    	   efClear(triggered);
   	   aOstatus = AOS_BUSY;
   	   pvPut(aOstatus);
	   strcpy(mess, "Turning actuators off");
   	   pvPut(mess);
	   gemLogMsg(GEMLOG_INFO,"AOS - Turning actuators off\n");
    	} state turnOff

    	when (efTest(triggered) && aosOn) {
           /* Nothing to do except clear flag, we're already on */
    	   efClear(triggered);
    	} state on

        /* check that pre-load is ok */
        when(preloadError) {
    	   /* Lets turn these bad boys off to protect the load cells */
   	   aOstatus = AOS_BUSY;
   	   pvPut(aOstatus);
	   strcpy(mess, "Preload low, turning aO off!");
   	   pvPut(mess);
	   gemLogMsg(GEMLOG_ERR,"AOS - Preload low, turning aO off!\n");
    	} state turnOff
    }

    state turnOff {
    	when () {
           /* lets turn this naughty little sub-system off */
           /* First of all take out the LC offsets */
	   strcpy(pcsConfFile, CONF_FILES_DIR);
	   strcat(pcsConfFile, "/pnuLcOffsetsNull.data");
	   status = pvload(pcsConfFile, top, 2, 1);

    	   if (status) {
	       strcpy(mess, "Error: Can't read null offset file");
   	       gemLogMsg(GEMLOG_ERR,"AOS - Error: Can't read null offset file\n");
		   aOstatus = AOS_ERROR;
           }
           else {
              aosLoop = AOS_OFF;	    /* turn aos control loop off */
    	      pvPut(aosLoop);
    	      /* Load the pvload file that turns the valves OFF */
	      strcpy(pcsConfFile, CONF_FILES_DIR);
	      strcat(pcsConfFile, "/pnuPidLoopsOff.data");
	      status = pvload(pcsConfFile, top, 2, 1);
   	      if (status) {
	    	 strcpy(mess, "Error: Can't read null parameter file");
			 gemLogMsg(GEMLOG_ERR,"AOS - Error: Can't read null parameter file\n");
   	         aOstatus = AOS_ERROR;
    	      } 
    	      else {
 	   	 strcpy(mess, "aO sub-system is OFF");
		 gemLogMsg(GEMLOG_INFO,"AOS - sub-system is OFF\n");
   	         aOstatus = AOS_OFF;
	      }
    	   }
    	   aosOn = AOS_OFF;     /* make sure da bugger is off */
    	   pvPut(aosOn);
   	   pvPut(aOstatus); /* Output the status, whatever happened */
    	   pvPut(mess); 
       } state off
    }
}

/* configuration information */
/* 
%%#define CONFIGURE_APPLICATION_NEEDS_CONSOLE_DRIVER
%%#define CONFIGURE_APPLICATION_NEEDS_CLOCK_DRIVER

%%#define CONFIGURE_MAXIMUM_TASKS           2
%%#define CONFIGURE_MAXIMUM_TIMERS          2
%%#define CONFIGURE_INIT_TASK_STACK_SIZE    (RTEMS_MINIMUM_STACK_SIZE * 2)

%%#define CONFIGURE_RTEMS_INIT_TASKS_TABLE

%%#define CONFIGURE_EXTRA_TASK_STACKS       (1 * RTEMS_MINIMUM_STACK_SIZE)

%%#include <rtems/confdefs.h> */

         
     
