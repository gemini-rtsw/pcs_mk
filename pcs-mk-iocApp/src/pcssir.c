static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: pcssir.c,v 1.4 2001/09/07 22:10:06 mbec Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	pcssir.c
 *
 * Description:
 *	Routines called from SIR records.
 *
 *-
 *
 * $Log: pcssir.c,v $
 * Revision 1.4  2001/09/07 22:10:06  mbec
 * checking in 3.13
 *
 * Revision 1.2  1999/12/13 21:49:01  jmaclean
 * Modified for ppc architecture. Included string.h
 *
 * Revision 1.1  1998/11/28 22:41:25  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:51  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:18  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:08  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:22  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.4  1997/06/19  10:59:58  anj
 * Final modifications for Beta release.
 *
 *
 ********************************************************************/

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

#include <epicsAssert.h>
#include <sirRecord.h>
#include <alarm.h>


/* Data for the health subroutine */

LOCAL const char *healthString[] = {
    "GOOD",		/* 0, No errors */
    "WARNING",		/* 1, Still working */
    "BAD",		/* 2, Failed */
};

LOCAL const short healthSeverity[] = {
    NO_ALARM,		/* 0, No errors */
    MINOR_ALARM,	/* Still working */
    MAJOR_ALARM,	/* Failed */
};


long rawstateSUB( struct sirRecord *psir )
{
  if( *(long *)psir->val == 0 )
    strcpy(psir->imss, "BOOTING");
  else if( *(long *)psir->val == 1 )
    strcpy(psir->imss, "INITIALISING");
  else if( *(long *)psir->val == 2 )
    strcpy(psir->imss, "RUNNING");
  return(0);
}


long healthSUB(struct sirRecord *psir) {
    int health;
    
    assert(psir->ftvl == DBF_STRING);
    health = atoi(psir->val);
    assert(health >= 0 && health <= 2);
    
    strcpy(psir->val, healthString[health]);
    psir->brsv = healthSeverity[health];
    
    return 1;
}


long debugSUB( struct sirRecord *psir )
{
  if( *(long *)psir->val == 0 )
    strcpy(psir->imss, "NONE");
  else if( *(long *)psir->val == 1 )
    strcpy(psir->imss, "MIN");
  else if( *(long *)psir->val == 2 )
    strcpy(psir->imss, "FULL");
  return(0);
}


long simulateSUB( struct sirRecord *psir )
{
  if( *(long *)psir->val == 0 )
    strcpy(psir->imss, "NONE");
  else if( *(long *)psir->val == 1 )
    strcpy(psir->imss, "VSM");
  else if( *(long *)psir->val == 2 )
    strcpy(psir->imss, "FAST");
  else if( *(long *)psir->val == 3 )
    strcpy(psir->imss, "FULL");
  return(0);
}


long inPositionSUB( struct sirRecord *psir )
{
  if( *(long *)psir->val == 0 )
    strcpy(psir->imss, "FALSE");
  else 
     if( *(long *)psir->val == 1 )
        strcpy(psir->imss, "TRUE");
     else
        if( *(long *)psir->val == 3 )
           strcpy(psir->imss, "ERROR");

  return(0);
}


long stateSUB( struct sirRecord *psir )
{
  if( *(long *)psir->val == 0 )
    strcpy(psir->imss, "STOPPED");
  else if( *(long *)psir->val == 1 )
    strcpy(psir->imss, "ACTIVE");
  return(0);
}
epicsRegisterFunction(stateSUB);
epicsRegisterFunction(rawstateSUB);
epicsRegisterFunction(inPositionSUB);
epicsRegisterFunction(healthSUB);
epicsRegisterFunction(debugSUB);
epicsRegisterFunction(simulateSUB);
