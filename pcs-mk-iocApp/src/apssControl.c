/********************************************************************
 *+
 * Module Name:
 *	apssControl.c
 *
 * Description:
 *	Control subroutines for the Air Pressure Support Subsystem.
 *
 *-
 *
 * $Log: apssControl.c,v $
 * Revision 1.8  2004/11/12 00:34:33  gemvx
 * Added permitted value clipping to Manual mode.  Previously, this was only applied in servo mode.
 *
 * Revision 1.7  2003/04/21 19:00:11  mbec
 * check for lolo values for apssBagCtrl.
 * ths fix was provided by Benjamin Irarrazaval and Pedro Gigoux.
 *
 * Revision 1.6  2001/09/07 22:10:01  mbec
 * checking in 3.13
 *
 * Revision 1.4  2001/09/04 19:44:31  mbec
 * removing old files
 *
 * Revision 1.3  1999/12/13 21:41:37  jmaclean
 * Modified for ppc architecture. Cast an argument of a prinf
 *
 * Revision 1.2  1998/12/06 23:32:31  jmaclean
 * Fixed servoing routine so that previous error is initialised to zero whenever the routine is entered. - jfm
 *
 * Revision 1.1  1998/11/28 22:41:03  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.2  1998/10/29 21:48:42  jmaclean
 * Merging repositories, this file from ent. ANJS latest APSS mods
 *
 * Revision 1.4  1998/10/06 22:23:10  jfm
 * APSS servo mods. ANJs last changes at NFM
 *
 * Revision 1.3  1998/03/03 15:23:26  jfm
 * Changed ZA control scheme to use valve set-point (no servo) -- anj
 *
 * Revision 1.2  1998/01/30 17:23:53  jfm
 * Changed control to add output selector etc. and proper PI servo
 * control of both schemes.
 * -- anj
 *
 * Revision 1.1  1997/06/17  15:38:30  anj
 * Implemented APSS.
 *
 *
 ********************************************************************/

/* Standard includes */

#include <epicsStdlib.h>
#include <epicsStdioRedirect.h>
#include <epicsExport.h>
#include <registryFunction.h>
#include <string.h>
#include <iocsh.h> 
#include <math.h>
#include <time.h>
#include <epicsPrint.h>
#include <subRecord.h>
#include "m1commands.h"
#include <epicsTime.h>

/* Debug variable */

int apssDebug = 0;
double ns2sec = 0.0000000010;

/********************************************************************
 *+
 * Routine name:
 *	apssBagCtrl
 *
 * Function:
 *	Implements the APSS Control scheme.
 *
 * Invocation:
 *	status = apssBagCtrl (psub, process);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)  Subroutine Record structure.
 *	(>) psub->a   (double)	P1, Pressure demand calc'd from MCS ZA
 *	(>) psub->b   (double)  Pe2, Servo error derived from Load-Cell
 *	(>) psub->c   (double)  scheme: 0=LC Servo, 1=ZA Const, 2=ZA Servo
 *	(>) psub->d   (double)  APSS Bag Pressure
 *	(>) psub->e   (double)  KpLC, Load-cell servo Proportional gain
 *	(>) psub->f   (double)  KiLC, Load-cell servo Integral gain
 *	(>) psub->g   (double)  output mode: DEFLATE, SERVO, FREEZE, MANUAL
 *	(>) psub->h   (double)  manual pressure demand
 *	(>) psub->i   (double)  max demand ROC on increase
 *	(>) psub->j   (double)  KcZA, Zenith Angle Constant gain
 *	(>) psub->k   (double)  KpZA, Zenith Angle servo Proportional gain
 *	(>) psub->l   (double)  KiZA, Zenith Angle servo Integral gain
 *	(>) psub->hihi(double)  Max servo output pressure (Manual can exceed)
 *	(>) psub->lolo(double)	deflate pressure demand
 *	(<) psub->val (double)  Demand output to pneumatic valves
 *	(>) process  ((*)())  Record process routine pointer, not used.
 *
 * Function value:
 *	status  (long)    Always returns 0, ignored by recSub.
 * 
 * Prior requirements:
 *	.
 *
 * Deficiencies:
 *	.
 *-
 */

long apssBagCtrl(struct subRecord *psub, long (*process)()) {
    static double lastDemand, lastError;
    static double lastTime;
    static int currentlyServoing;
    double timeNow, nanoSec;
    short servoScheme;
    double newError=0, Kp=0, Ki=0, newDemand=0, deltaT=0, deltaE, deltaD;
    epicsTimeStamp startTime;           /* system time at start of task     */
   
    if (apssDebug) printf("apssBagCtrl:scheme=%d\n", (int) psub->c);
    
    switch ((int)psub->c) {
    	case 0:
	    newError = psub->b;
	    Kp = psub->e;
	    Ki = psub->f;
	    servoScheme = TRUE;
	    break;
    	
    	case 1:
	    newError = psub->d - psub->a;
	    Kp = psub->k;
	    Ki = psub->l;
	    servoScheme = TRUE;
	    break;
    	
    	case 2:
	    newDemand = psub->a * psub->j;
	    servoScheme = FALSE;
	    break;
    	
    	default:
	    printf("apssBagCtrl: Unknown control scheme #%d\n", (int) psub->c);
	    return -1;
    }
    
    /* TODO: mrippa 20170824 N.B. Fix this to have an accurate deltaT in seconds.
     * This control loop is a 1 second loop, so the sensible value for deltaT here is 1.
     *
     * If the sample rate of this loop should change, this would break.
     * The proper fix is to calculte the real deltaT using nanoseconds precision
     * available in the epicsTimeStamp structure.
     * */
    epicsTimeGetCurrent(&startTime); 
    nanoSec = (double)startTime.nsec * ns2sec;
    if (apssDebug) errlogPrintf("startTime.secPastEpoch=%d startTime.nsec=%d nanoSec=%g\n", (int)startTime.secPastEpoch, 
    											      (int)startTime.nsec, 
											      nanoSec);
    timeNow = startTime.secPastEpoch + nanoSec;
    if (timeNow > lastTime) {
    	deltaT = timeNow - lastTime;
    } else {
    	deltaT = 1; /*Only works for Fs=1 Hz*/ 
    }

    if (apssDebug) errlogPrintf("timeNow=%d lastTime=%d deltaT=%g nanoSec=%g\n", (int)timeNow, (int)lastTime, deltaT, nanoSec);
    
    switch ((int) psub->g) {
	case APSS_DEFLATE:
	    newDemand = psub->lolo;
	    currentlyServoing = FALSE;
	    if (apssDebug) printf("apssBagCtrl: APSS_DEFLATE\n");
	    break;

	case APSS_SERVO:
	    if (servoScheme) {
	    	if(currentlyServoing) {
			deltaE = newError - lastError;
		}
		else {
			/* first time thru the servo routine, deltaE 	*/
			/* must equal the full error signal		*/
	    		deltaE = newError;
	    		currentlyServoing = TRUE;
	    	}
	    	deltaD = Kp * deltaE + Ki * newError * deltaT;
	    	if (deltaD > psub->i) {
                    printf("apssBagCtrl: CLAMPING! excursion of %g exceeded max limit of %g\n", deltaD, psub->i);
	    	    deltaD = psub->i;
	    	}
                
                if (deltaD < -1*(psub->i) ) {
                    printf("apssBagCtrl: CLAMPING! excursion of %g exceeded Negative max limit of %g\n", deltaD, psub->i );
	    	    deltaD = -1*(psub->i);
                }
	    	
                if (apssDebug) printf("apssBagCtrl: APSS_SERVO deltaE=%g ROClimit=%g deltaD=%g\n", deltaE, psub->i, deltaD);
	    	
	    	/* Inflate starting from zero */
	    	if (lastDemand < 0) lastDemand = 0;
	    	newDemand = lastDemand + deltaD;
	    }
 	    /* catch lo and hi demands */
	    if (newDemand < psub->lolo) newDemand = psub->lolo;
	    else if (newDemand > psub->hihi) newDemand = psub->hihi;
	    break;

	case APSS_FREEZE:
	    newDemand = lastDemand;
	    currentlyServoing = FALSE;
	    if (apssDebug) printf("apssBagCtrl: APSS_FREEZE\n ");
	    break;

	case APSS_MANUAL:
	    newDemand = psub->h;
	    currentlyServoing = FALSE;
	    if (apssDebug) printf("apssBagCtrl: APSS_MANUAL\n ");
 	    /* catch lo and hi demands */
	    if (newDemand < psub->lolo) newDemand = psub->lolo;
	    else if (newDemand > psub->hihi) newDemand = psub->hihi;
	    break;
	
	default:
	    printf("apssBagCtrl: Output selector value %g not recognised\n",
			psub->g);
	    break;
    }
    if (apssDebug) printf("newDemand=%g\n", newDemand);
    
    psub->val = newDemand;
    
    /* Save some stuff for next time */
    lastError  = newError;
    lastDemand = newDemand;
    lastTime   = timeNow;
    
    /* Done */
    return 0;
}
epicsRegisterFunction(apssBagCtrl);
epicsExportAddress(int, apssDebug);

