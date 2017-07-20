program apssControl

%%static struct {void *v; char *c;} rcsid = {&rcsid, "$Id: apssInfDef.st,v 1.4 2004/11/11 21:54:58 gemvx Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	apssInfDef.stpp
 *
 * Description:
 *	State machine that controls inflation and deflation of the APSS
 *	From a command given by a record state, inflates or deflates the APSS
 *	as demanded. Can be commanded from eng screen or the PARK SNL program.
 *	Operation can be reversed at any stage.
 *
 *	Inflation sequence:
 *	The inner and outer seals are inflated first followed by the 'bag'.
 *
 *	Deflation sequence:
 *	'Bag' is deflated first followd by the seals.
 *
 *-
 *
 */
 /* *INDENT-OFF */
/*
 *
 * $Log: apssInfDef.st,v $
 * Revision 1.4  2004/11/11 21:54:58  gemvx
 * Prevent automatic reversion to servo mode when changing states.  This is to
 * support the new UNPARK algorithm.
 *
 * Revision 1.3  2001/09/07 22:10:01  mbec
 * checking in 3.13
 *
 * Revision 1.1  2001/09/04 20:30:47  mbec
 * *** empty log message ***
 *
 * Revision 1.6  1999/12/13 21:42:16  jmaclean
 * Modified for ppc architecture. Included math.h
 *
 * Revision 1.5  1999/11/30 20:00:56  jmaclean
 * Inflate/defalte timeouts now taken from records, not hardcoded.
 *
 * Revision 1.4  1999/11/13 01:48:28  jmaclean
 * Inflation timeout increased
 *
 * Revision 1.3  1999/05/12 03:16:06  jmaclean
 * Modified for re-implementation of PARK
 *
 * Revision 1.2  1999/04/27 20:35:55  jmaclean
 * Inflation time out extended
 *
 * Revision 1.1  1999/03/12 19:41:30  jmaclean
 * APSS Inflate/deflate state machine.
 * 1st implementation - JFM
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
%%#include <math.h>
#include "m1defines.h"

/* Pre-processor Macros */

#define equal(dmd,val,tol)	(fabs((dmd)-(val))<(tol))

/* Declarations & Definitions */

#define APSS_CTRL_OFF  		0
#define APSS_CTRL_ON   		1
#define APSS_CTRL_IN_POSITION  	1

/* APSS Inflate/Deflate switch */
double apssInflate;
assign apssInflate to "{top}apssInflate";
evflag triggered;
monitor apssInflate;
sync apssInflate triggered;


/* Main apss on/off switch */
double apssOn;
assign apssOn to "{top}apssOn";

/* status */
short status;
assign status to "{top}apss:ctrlStatus";

/* status message */
string mess;
assign mess to "{top}apss:ctrlStatusMsg";

/* Inner seal */
double innerPressure;
assign innerPressure to "{top}apssSeals:innerPressure";
monitor innerPressure;

double innerDemand;
assign innerDemand to "{top}PNB041:PnuDemand";
monitor innerDemand;

int innerMode;
assign innerMode to "{top}apssSeals:mode:inner";

/* Outer seal */
double outerPressure;
assign outerPressure to "{top}apssSeals:outerPressure";
monitor outerPressure;

double outerDemand;
assign outerDemand to "{top}PNB014:PnuDemand";
monitor outerDemand;

int outerMode;
assign outerMode to "{top}apssSeals:mode:outer";

/* air bag */
double bagPressure;
assign bagPressure to "{top}apssPressure";
monitor bagPressure;

double bagDemand;
assign bagDemand to "{top}apss:demand";

int bagMode;
assign bagMode to "{top}apss:outSel";

double inPosition;
assign inPosition to "{top}apss:inPosition";
monitor inPosition;

/* Timeout values */
float tBagInflate;
assign tBagInflate to "{top}park:pressurise:time";
monitor tBagInflate;

float tBagDeflate;
assign tBagDeflate to "{top}park:depressurise:time";
monitor tBagDeflate;

float tSealsInflate;
assign tSealsInflate to "{top}park:inflate:time";
monitor tSealsInflate;

float tSealsDeflate;
assign tSealsDeflate to "{top}park:deflate:time";
monitor tSealsDeflate;

float tCmdDelay;

/* tolerances and levels */
double innerInflateTolerance;
double outerInflateTolerance;

double innerDeflateLevel;
double outerDeflateLevel;

double bagDeflateLevel;


/* State Sets */

ss apssCtrl {
    state boot {
    	when () {
    	    /* Processing to do at startup */
    	    efClear(triggered);
            innerInflateTolerance = 0.5;
            outerInflateTolerance = 0.5;
            innerDeflateLevel = 0.5;
            outerDeflateLevel = 0.5;
            bagDeflateLevel = 0.05;
            tCmdDelay = 2;
            status = APSS_CTRL_DEFLATED;
            pvPut(status);
	    strcpy(mess, "Intialised");
    	    pvPut(mess);
    	} state idle
    }
    
    state idle {
    	when (efTest(triggered) && apssInflate == APSS_CTRL_INFLATE) {
    	   /* Lets inflate this thing, staring with the seals */
    	   efClear(triggered);
	   strcpy(mess, "Inflating seals");
   	   pvPut(mess);
           status = APSS_CTRL_BUSY;
           pvPut(status);
   	   apssOn = APSS_CTRL_ON;
   	   pvPut(apssOn);
   	   innerMode = APSS_SEAL_INFLATE;
   	   pvPut(innerMode);
   	   outerMode = APSS_SEAL_INFLATE;
   	   pvPut(outerMode);
   	   %%epicsThreadSleep(tCmdDelay);
    	} state inflatingSeals
    	
    	when (efTest(triggered) && apssInflate == APSS_CTRL_DEFLATE) {
    	   /* Pull the plug, deflate the bag first */
    	   efClear(triggered);
           status = APSS_CTRL_BUSY;
           pvPut(status);
   	   /* Make sure APSS is ON in case it has been turned off */
   	   apssOn = APSS_CTRL_ON;
   	   pvPut(apssOn);
	   strcpy(mess, "Deflating air bag");
   	   pvPut(mess);
   	   bagMode = APSS_DEFLATE;
   	   pvPut(bagMode);
     	} state deflatingBag
     }
     
     state inflatingSeals {
        when(equal(innerDemand, innerPressure, innerInflateTolerance) &&
      	     equal(outerDemand, outerPressure, outerInflateTolerance)) {
      	   /* Seals are up, give the bag a blow job */
           status = APSS_CTRL_BUSY;
           pvPut(status);
	   strcpy(mess, "Seals inflated: Inflating bag");
   	   pvPut(mess);
	   /* AWE don't automatically put into servo mode */
   	   /* bagMode = APSS_SERVO; */
   	   /* pvPut(bagMode); */
   	   %%epicsThreadSleep(tCmdDelay);
   	} state inflatingBag
   	
   	when(delay(tSealsInflate)) {
  	   /* Seals didn't inflate. Tell the world */
           status = APSS_CTRL_ERROR;
           pvPut(status);
	   strcpy(mess, "ERROR: Seal(s) won't inflate");
   	   pvPut(mess);
   	} state idle

   	when (efTest(triggered) && apssInflate == APSS_CTRL_DEFLATE) {
    	   /* About turn, deflate the buggers */
    	   efClear(triggered);
           status = APSS_CTRL_BUSY;
           pvPut(status);
   	   /* Make sure APSS is ON in case it has been turned off */
   	   apssOn = APSS_CTRL_ON;
   	   pvPut(apssOn);
	   strcpy(mess, "Deflating seals");
   	   pvPut(mess);
   	   innerMode = APSS_SEAL_DEFLATE;
   	   pvPut(innerMode);
   	   outerMode = APSS_SEAL_DEFLATE;
   	   pvPut(outerMode);
   	} state deflatingSeals
     }
     
     state inflatingBag {
        when(inPosition == APSS_CTRL_IN_POSITION) {
           /* We're there, tell the world then go back to thumb twiddling */
           status = APSS_CTRL_INFLATED;
           pvPut(status);
	   strcpy(mess, "APSS inflated");
   	   pvPut(mess);
   	} state idle
           
   	when(delay(tBagInflate)) {
   	   /* Bag didn't inflate. Tell the world */
           status = APSS_CTRL_ERROR;
           pvPut(status);
	   strcpy(mess, "ERROR: Air bag inflation timeout");
   	   pvPut(mess);
   	} state idle

    	when (efTest(triggered) && apssInflate == APSS_CTRL_DEFLATE) {
    	   /* someone changed their mind, deflate the bag */
    	   efClear(triggered);
           status = APSS_CTRL_BUSY;
           pvPut(status);
   	   /* Make sure APSS is ON in case it has been turned off */
   	   apssOn = APSS_CTRL_ON;
   	   pvPut(apssOn);
	   strcpy(mess, "Deflating air bag");
   	   pvPut(mess);
   	   bagMode = APSS_DEFLATE;
   	   pvPut(bagMode);
     	} state deflatingBag
      }

     state deflatingBag {
        when(bagPressure < bagDeflateLevel) {
           /* bag is down, deflate the seals */
           status = APSS_CTRL_BUSY;
           pvPut(status);
	   strcpy(mess, "Bag deflated: Deflating seals");
   	   pvPut(mess);
   	   innerMode = APSS_SEAL_DEFLATE;
   	   pvPut(innerMode);
   	   outerMode = APSS_SEAL_DEFLATE;
   	   pvPut(outerMode);
   	} state deflatingSeals
   	
   	when(delay(tBagDeflate)) {
   	   /* Bag didn't deflate. Tell the world */
           status = APSS_CTRL_ERROR;
           pvPut(status);
	   strcpy(mess, "ERROR: Air bag deflation timeout");
   	   pvPut(mess);
   	} state idle

    	when (efTest(triggered) && apssInflate == APSS_CTRL_INFLATE) {
    	   /* Reverse, inflate bag */
    	   efClear(triggered);
           status = APSS_CTRL_BUSY;
           pvPut(status);
   	   /* Make sure APSS is ON in case it has been turned off */
   	   apssOn = APSS_CTRL_ON;
   	   pvPut(apssOn);
	   strcpy(mess, "Inflating Bag");
   	   pvPut(mess);
	   /* AWE don't automatically put into servo mode */
   	   /* bagMode = APSS_SERVO; */
   	   /* pvPut(bagMode); */
   	   %%epicsThreadSleep(tCmdDelay);
   	} state inflatingBag
     }
   	
     state deflatingSeals {
        when(innerPressure < innerDeflateLevel &&
      	     outerPressure < outerDeflateLevel) {
      	   /* Seals are down. Our work here is done */
   	   apssOn = APSS_CTRL_OFF;
   	   pvPut(apssOn);
           status = APSS_CTRL_DEFLATED;
           pvPut(status);
	   strcpy(mess, "APSS Deflated");
   	   pvPut(mess);
   	} state idle

   	when(delay(tSealsDeflate)) {
   	   /* Seals didn't deflate. Spread the word */
           status = APSS_CTRL_ERROR;
           pvPut(status);
	   strcpy(mess, "ERROR: Seal deflation timeout");
   	   pvPut(mess);
   	} state idle

    	when (efTest(triggered) && apssInflate == APSS_CTRL_INFLATE) {
    	   /* Turn about, inflate the seals */
    	   efClear(triggered);
           status = APSS_CTRL_BUSY;
           pvPut(status);
   	   /* Make sure APSS is ON in case it has been turned off */
   	   apssOn = APSS_CTRL_ON;
   	   pvPut(apssOn);
	   strcpy(mess, "Inflating seals");
   	   pvPut(mess);
   	   innerMode = APSS_SEAL_INFLATE;
   	   pvPut(innerMode);
   	   outerMode = APSS_SEAL_INFLATE;
   	   pvPut(outerMode);
   	   %%epicsThreadSleep(tCmdDelay);
    	} state inflatingSeals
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

