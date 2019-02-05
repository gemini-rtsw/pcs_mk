program pssRaiseLower

/* %%static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: pssRaiseLower.st,v 1.6 2013/11/05 21:58:28 gemvx Exp $"}; */
/********************************************************************
 *+
 * Module Name:
 *	pssRaiseLower.stpp
 *
 * Description:
 *	A sequencer program that raises the mirror from the rest pads 
 *  onto the axial supports and lowers the mirror from the axial 
 *  supports on to the restpads without overloading the axial supports.
 *  
 *  Raising M1:
 *  The 6 axial sectors are raised by a set volume for each move until
 *  the sector has a load greater than a pre-determind minimum. This ensures
 *  that all sectors pick up the mirror together, avoiding damage to load cells.
 *  The mirror is then raised on the axial coarse master cylinders using
 *  the position control loop until it is within a small distance, (in Z), from
 *  the target position, at which point the fine motors are enabled and the 
 *  position control loop is in its normal operating mode.
 *
 *  Lowering M1:
 *  The 6 axial sectors are lowered by a set volume for each move until
 *  the sector has a load lower than a pre-determind maximum. This ensures
 *  that all sectors set down the mirror together, avoiding damage to load
 *  cells. With M1 set down, and most of its weight on the rest pads the
 *  axial supports are retracted from the back of the mirror. This helps to
 *  prevent lateral stress building up in the flexures.
 *
 *-
 *INDENT-OFF
 * $Log: pssRaiseLower.st,v $
 * Revision 1.6  2013/11/05 21:58:28  gemvx
 * Add centering in park and unpark paths.
 *
 * Revision 1.5  2013/02/01 00:42:44  gemvx
 * Fixed the PSS move timeout calculation
 *
 * Revision 1.4  2002/07/11 02:14:34  gemvx
 * lowering overloaded sector trace statement in the right place
 *
 * Revision 1.3  2001/09/07 22:10:07  mbec
 * checking in 3.13
 *
 * Revision 1.1  2001/09/04 20:30:49  mbec
 * *** empty log message ***
 *
 * Revision 1.11  2001/02/26 19:23:02  mbec
 * added gemlogmsg
 * unpark sequence does an inflate from start
 *
 * Revision 1.10  2000/10/27 01:39:10  mbec
 * 	updated CP value for pssParameters.data
 * 	retracted volume for MC's is now pvloaded:
 * 		added pss:raiseLowerRetVol definition for MK and CP
 * 		updated pssRaiseLower.stpp
 * 		added new record in pssRaiseLower.sch
 *
 * Revision 1.9  2000/09/26 19:35:33  mbec
 * bring code up to date with the autofill command
 *
 * Revision 1.1  2000/09/26 02:51:03  mbec
 * V1-6-5 25 September 2000 - MBEC
 * 	renamed the new files so that they do not get compiled bu default
 * 	when running gmake.
 *
 * Revision 1.1  2000/09/26 00:54:52  mbec
 * cutting V1-6-4 release
 *
 * Revision 1.7  2000/02/09 00:45:13  jmaclean
 * Now switches PSS off when lowered
 *
 * Revision 1.6  1999/12/13 21:50:19  jmaclean
 * Modified for ppc architecture. Included string.h
 *
 * Revision 1.5  1999/11/30 20:05:13  jmaclean
 * Modified to include APSS load in check for raising.
 *
 * Revision 1.4  1999/05/12 03:16:14  jmaclean
 * Modified for re-implementation of PARK
 *
 * Revision 1.3  1999/03/12 19:43:31  jmaclean
 * Now includes complete raise cycle, up to PSS_DEFN_CMD position.
 *
 * Revision 1.2  1998/12/06 23:33:57  jmaclean
 * Now does not retract all the way to zero, leaves some fluid in in case we need to retract the axials off of the back of the mirror. - jfm
 *
 * Revision 1.1  1998/11/28 22:41:31  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1  1998/11/23 21:15:16  jmaclean
 * Automatic raise/lower added - jfm
 *
 *INDENT-ON
 ********************************************************************/

/*
 * Include Files
 */

%%#include <epicsStdlib.h>
%%#include <epicsStdioRedirect.h>
%%#include <epicsExport.h>
%%#include <registryFunction.h>
%%#include <iocsh.h> 
%%#include <string.h>
%%#include <math.h>
%%#include <ctype.h>

%%#include <epicsThread.h>
#include "m1defines.h"
%%#include "gemLogMsg.h"

/* Definitions. */

/* volume control */
#define POSITION	0
#define IN 		4
#define DELTA_VOL 	0 
#define ABS_VOL 	1 

#define AXIAL_FILL_VOL  40 /* absolute vol in axial coarse MCs when filling */
#define X_DEFINER_CENTER 0 /* absolute posn of X-def when centered          */
#define LATERAL_CENTER -100 /* absolute posn of laterals when centered      */

/* master cylinder operation */
#define NR_AXIAL_SECTORS 	6
#define ML_PER_STEP 		0.000307	/* for coarse axials */
#define ALARM_FLAG 		2		/* Indicates sector overload */
#define ON 			1		/* for pss control loop */
#define ENABLE			1		/* for motor enable */
/*#define FINE_TIMEOUT 150 /* longest time required for fine mc to center */
#define FINE_TIMEOUT 300 /* REL-3614 temporary increase  */


/* Raise/Lower 'command' and status interface */

double raiseLowerCmd;
assign raiseLowerCmd to "{top}pss:raiseLower";
monitor raiseLowerCmd;
evflag triggered;
sync   raiseLowerCmd triggered;

double raiseLowerStat;
assign raiseLowerStat to "{top}pss:raiseLowerStatus";
string mess;
assign mess to "{top}pss:raiseLowerStatusMsg";


/* Input Sector and APSS loads */

double apssLoad;
assign apssLoad to "{top}apssLoad";
monitor apssLoad;

double sectorLoad[NR_AXIAL_SECTORS];
assign sectorLoad[0] to "{top}pss:ps:AxHydLoad.VALA";
assign sectorLoad[1] to "{top}pss:ps:AxHydLoad.VALB";
assign sectorLoad[2] to "{top}pss:ps:AxHydLoad.VALC";
assign sectorLoad[3] to "{top}pss:ps:AxHydLoad.VALD";
assign sectorLoad[4] to "{top}pss:ps:AxHydLoad.VALE";
assign sectorLoad[5] to "{top}pss:ps:AxHydLoad.VALF";
monitor sectorLoad;

/* Motor status */

double motorsMoving;
assign motorsMoving to "{top}pss:MotorsReady";
monitor motorsMoving;

/* Tz position error */
double zError;
assign zError to "{top}pss:calcPosnErr.VALC";
monitor zError;

/* PSS in position status */
double pssInPosition;
assign pssInPosition to "{top}pss:inPosnBO";
monitor pssInPosition;

/* emergency stop */
double eStop;
assign eStop to "{top}pss:eStop.PROC";

/* overtravel and LCoverload */
/* we're concerned with the event rather than the actual values */

int soft_ilockOvertravel;
assign soft_ilockOvertravel to "{top}cmd:overtravel";
monitor soft_ilockOvertravel;
evflag evt_ilockOvertravel;
sync soft_ilockOvertravel evt_ilockOvertravel;


int soft_ilockLCoverload;
assign soft_ilockLCoverload to "{top}cmd:LCoverload";
monitor soft_ilockLCoverload;
evflag evt_ilockLCoverload;
sync soft_ilockLCoverload evt_ilockLCoverload;


/* Limits and parameters */

double mirrorWeight;
assign mirrorWeight to "{top}apss:mirrorWeight";
monitor mirrorWeight;

/* amount to increment MCs each time */
double increment;
assign increment to "{top}pss:raiseLowerInc";
monitor increment;

/* retracted volume demand for MCs */
double retracted_vol;
assign retracted_vol to "{top}pss:raiseLowerRetVol";
monitor retracted_vol;


/* Sector load at which sector is considered raised */
double loadWithoutApss;
assign loadWithoutApss to "{top}pss:raisedLoad";
monitor loadWithoutApss;

/* Sector load at which sector is considered lowered */
double loadWithApss;
assign loadWithApss to "{top}pss:loweredLoad";
monitor loadWithApss;

/* Position error at which to switch from coarse to fine axial MCs */
double coarseTolerance;
assign coarseTolerance to "{top}pss:coarseTolerance";
monitor coarseTolerance;

/* Indicates if sector is considered overloaded */
double overload;
assign overload to "{top}pssSectorOvld";
monitor overload;

double sectorOverloadWarning;
assign sectorOverloadWarning to "{top}pss:ps:AxHydLoad.A";

/* pss control loop ON/OFF */
double pss;
assign pss to "{top}pssOn";

/* Motor demand enable/disable */
short motEnable;
assign motEnable to "{top}pss:motEnable";
					 
/* Outputs to motor demands */

double volSrc;
assign volSrc to "{top}pss:volDmdSrc";
monitor volSrc;

double posSrc;
assign posSrc to "{top}pss:posnDmdSrc";
monitor posSrc;


double xDefinerPosn;
assign xDefinerPosn to "{top}MCB001:M1:Encoder";
monitor xDefinerPosn;
double latPlusXPosn;
assign latPlusXPosn to "{top}MCB036:M1:Encoder";
monitor latPlusXPosn;
double latMinusXPosn;
assign latMinusXPosn to "{top}MCB035:M2:Encoder";
monitor latMinusXPosn;

double xDefinerDmd;
assign xDefinerDmd to "{top}pss:volSetIn.A";
double latPlusXDmd;
assign latPlusXDmd to "{top}pss:volSetIn.B";
double latMinusXDmd;
assign latMinusXDmd to "{top}pss:volSetIn.C";
double sectorDemand[NR_AXIAL_SECTORS];	/* axial demands */
assign sectorDemand[0] to "{top}pss:volSetIn.D";
assign sectorDemand[1] to "{top}pss:volSetIn.E";
assign sectorDemand[2] to "{top}pss:volSetIn.F";
assign sectorDemand[3] to "{top}pss:volSetIn.G";
assign sectorDemand[4] to "{top}pss:volSetIn.H";
assign sectorDemand[5] to "{top}pss:volSetIn.I";
double absDelta;
assign absDelta to "{top}pss:volSetIn.J";
double volSrcApply;
assign volSrcApply to "{top}pss:volSetIn.PROC";

double sectorVol[NR_AXIAL_SECTORS];	/* axial positions */
assign sectorVol[0] to "{top}MCB005:M1:Encoder";
assign sectorVol[1] to "{top}MCB006:M1:Encoder";
assign sectorVol[2] to "{top}MCB010:M1:Encoder";
assign sectorVol[3] to "{top}MCB027:M1:Encoder";
assign sectorVol[4] to "{top}MCB031:M1:Encoder";
assign sectorVol[5] to "{top}MCB032:M1:Encoder";

/* motor velocity. Assume they are all the same! */
double motVelocity;
assign motVelocity to "{top}MCB005:M1:MaxVel";
monitor motVelocity;

/* delay for motors to start moving */
float motorStartDelay;
assign motorStartDelay to "{top}pss:raiseMotDelay";
monitor motorStartDelay;

/* Apply the volume set to the pss loop */
double doIt;
assign doIt to "{top}pss:selVolDmd.H";

/* internal variables */

int moveRequired;
int retracted;
int inFillPosition;
int moveDistance;
int i;
float moveTimeout;
double targetLoad; 

/*********************************************************
 * State Set
 ********************************************************/

ss pssRaiseLower {
	state boot {
	/* From sequencer start up only */

		when() {
	    		efClear(evt_ilockOvertravel);
	    		efClear(evt_ilockLCoverload);
	    
			raiseLowerStat = RAISE_LOWER_READY;
			pvPut(raiseLowerStat);
			strcpy(mess, "Ready");
			pvPut(mess);
			gemLogMsg(GEMLOG_DEBUG,"PSS - Initialised\n");
			retracted = FALSE;
		    	inFillPosition = FALSE;
			posSrc = PSS_NOP;
			pvPut(posSrc);
		    } state idle
	}
	
	state idle {
		/* from boot, busy, move, moving, finePositioning */
		when(efTestAndClear(triggered))	{
			raiseLowerStat = RAISE_LOWER_BUSY;
			pvPut(raiseLowerStat);
		} state busy
	}
		
	state busy {
		/* From busy, idle, moving, coarsePositioning, finePositioning*/
		when(raiseLowerCmd == RAISE_LOWER_RAISE) {
		/* Raise command received. Take up load equally on axial */
		/* sectors						 */
			retracted = FALSE;	  /* Raising, so we are no */
						  /* longer retracted!     */
			
			absDelta = DELTA_VOL;     /* unless retracting */
			pvPut(absDelta);	  /* use deltas */
			xDefinerDmd = 0;	  /* Don't move X-defs */
			pvPut(xDefinerDmd);
			latPlusXDmd  = 0;	  /* or laterals */
			pvPut(latPlusXDmd);
			latMinusXDmd = 0;
			pvPut(latMinusXDmd);

			strcpy(mess, "Raising by volume");
			pvPut(mess);
			gemLogMsg(GEMLOG_INFO,"PSS - Raising by volume\n");
			/* How much load each sector should take depends */
			/* upon the state of the APSS. If the APSS is    */
			/* inflated then we need less load per sector    */
			if( apssLoad > (mirrorWeight * 0.3)) {
				targetLoad = loadWithApss;
			} else {
				targetLoad = loadWithoutApss;
			}

			moveRequired = 0;	/* assume no move is required*/
			for( i=0; i<NR_AXIAL_SECTORS; i++) {
				if(sectorLoad[i] < targetLoad) {
					sectorDemand[i] = increment;
					pvPut(sectorDemand[i]);
					moveRequired++;
					moveDistance = increment;
				} else 
					sectorDemand[i] = 0;
				pvPut(sectorDemand[i]);
			}	
		} state move

		when(raiseLowerCmd == RAISE_LOWER_LOWER) {
		/* Lower command received. Set down M1, sharing load equally */
		/* on axial sectors					     */
			absDelta = DELTA_VOL;
			pvPut(absDelta);	  /* use deltas */
			xDefinerDmd = 0;	  /* Don't move X-defs */
			pvPut(xDefinerDmd);
			latPlusXDmd  = 0;	  /* or laterals */
			pvPut(latPlusXDmd);
			latMinusXDmd = 0;
			pvPut(latMinusXDmd);

			/* first check for overloaded sectors and move them */
			moveRequired = 0;
			pvGet(sectorOverloadWarning);
			for( i=0; i<NR_AXIAL_SECTORS; i++) {
			  if(sectorLoad[i] > sectorOverloadWarning) {
			    strcpy(mess, "Lowering overloaded sectors");
			    pvPut(mess);
			    gemLogMsg(GEMLOG_INFO,"PSS - Lowering overloaded sector %d\n",i+1);
			    sectorDemand[i] = -1 * increment;
			    pvPut(sectorDemand[i]);
			    moveRequired++;
			    moveDistance = increment;
			  }
			  else
			    sectorDemand[i] = 0;
			  pvPut(sectorDemand[i]);
			}
			
			/* If no sectors were overloaded then we can lower */
			/* the sectors normally                            */
			if(!moveRequired ) {
			   strcpy(mess, "Lowering by volume");
			   pvPut(mess);
			   gemLogMsg(GEMLOG_INFO,"PSS - Lowering by volume\n");
			   for( i=0; i<NR_AXIAL_SECTORS; i++) {
			     pvGet(sectorVol[i]);
			     if(sectorLoad[i] > loadWithApss || sectorVol[i] > (increment + retracted_vol)) {
			       sectorDemand[i] = -1 * increment;
			       pvPut(sectorDemand[i]);
			       moveRequired++;
			       moveDistance = increment;
			     }
			     else 						 
			       sectorDemand[i] = 0;
			     pvPut(sectorDemand[i]);
			   }
			}
			
			if(!moveRequired && retracted == FALSE) {
            /* M1 set down, retract supports? */       	
			   strcpy(mess, "Retracting supports");
				pvPut(mess);
				gemLogMsg(GEMLOG_INFO,"PSS - Retracting supports\n");
				moveRequired++;
				retracted = TRUE;
				moveDistance = 200; /* arbirary number! */
				absDelta = ABS_VOL;
				pvPut(absDelta);	  /* use absolutes */
				xDefinerDmd = xDefinerPosn;
				pvPut(xDefinerDmd);
				latPlusXDmd = latPlusXPosn;
				pvPut(latPlusXDmd);
				latMinusXDmd = latMinusXPosn;
				pvPut(latMinusXDmd);	
				for( i=0; i<NR_AXIAL_SECTORS; i++) {
					sectorDemand[i] = retracted_vol;
					pvPut(sectorDemand[i]);
				   }
			   }	
		} state move

		when(raiseLowerCmd == RAISE_LOWER_IDLE) {
			raiseLowerStat = RAISE_LOWER_READY;
			pvPut(raiseLowerStat);
			strcpy(mess, "Ready");
			pvPut(mess);
			gemLogMsg(GEMLOG_INFO,"PSS - Ready\n");
			} state idle

		when(raiseLowerCmd == RAISE_LOWER_FILL && inFillPosition == FALSE) {
			   /* Move MCs for filling */
        	 	   strcpy(mess, "Moving master cylinders for fill");
			   pvPut(mess);
			   gemLogMsg(GEMLOG_INFO,"PSS - Moving master cylinders for fill\n");
			   moveRequired++;
			   inFillPosition = TRUE;
			   moveDistance = 200; /* arbirary number! */
			   absDelta = ABS_VOL;
			   pvPut(absDelta);    /* use absolutes */
			   xDefinerDmd = X_DEFINER_CENTER;
			   pvPut(xDefinerDmd);
			   latPlusXDmd = LATERAL_CENTER;
			   pvPut(latPlusXDmd);
			   latMinusXDmd = LATERAL_CENTER;
			   pvPut(latMinusXDmd); 
			   for( i=0; i<NR_AXIAL_SECTORS; i++) {
		    	  sectorDemand[i] = AXIAL_FILL_VOL;
		    	  pvPut(sectorDemand[i]);
        	 }
		} state move

		when(raiseLowerCmd == RAISE_LOWER_FILL && inFillPosition == TRUE) {
		   /* MC are in posn for filling so we're done */
         	  moveRequired = FALSE;
		   inFillPosition = FALSE; /* ready For next time */
      		} state move
	}


	state move {
		/* From busy, move */
		 
		when(moveRequired) {
			volSrcApply = 1;	/* Apply changes to dmd set */
			pvPut(volSrcApply);
			/* moveTimeout = moveDistance * motVelocity * ML_PER_STEP * 1.2; */
			/* AWE Jan'07 This timou calc is wrong ... fixing */
			moveTimeout = ((moveDistance / ML_PER_STEP)/ motVelocity) * 1.2;
			gemLogMsg(GEMLOG_INFO,"PSS - moveTimeout = %f (dist: %d  ml: %f, vel: %f)\n",moveTimeout, moveDistance, (moveDistance / ML_PER_STEP), motVelocity);
			if(FINE_TIMEOUT > moveTimeout)
			   moveTimeout = FINE_TIMEOUT;
			gemLogMsg(GEMLOG_INFO,"PSS - compare with fine, moveTimeout = %f\n",moveTimeout);	
			volSrc = IN;
			pvPut(volSrc);
			doIt = 1;
			pvPut(doIt);
			pss = ON;
			pvPut(pss);
			motEnable = ON;
			pvPut(motEnable);
			/* let motors start */
			%%epicsThreadSleep(motorStartDelay);  
			gemLogMsg(GEMLOG_INFO,"PSS - moveRequired %d\n",moveRequired);
		} state moving

		when(!moveRequired && (raiseLowerCmd == RAISE_LOWER_RAISE)) {
			raiseLowerStat = RAISE_LOWER_COARSE_POSITIONING;
			pvPut(raiseLowerStat);
			strcpy(mess, "Coarse Positioning");
			pvPut(mess);
			gemLogMsg(GEMLOG_INFO,"PSS - Coarse Positioning\n");
			posSrc = PSS_POSTPARK;
			pvPut(posSrc);
			volSrc = POSITION;
			pvPut(volSrc);
			/*make sure PSS is on. Needed for coming out of ilock*/
			pss = ON;
			pvPut(pss);
			motEnable = ON;
			pvPut(motEnable);
		} state coarsePositioning

		when(!moveRequired && raiseLowerCmd != RAISE_LOWER_RAISE) {
			raiseLowerCmd = RAISE_LOWER_IDLE;
			pvPut(raiseLowerCmd);
			pss = OFF;
			pvPut(pss);
			strcpy(mess, "Ready");
			pvPut(mess);
			gemLogMsg(GEMLOG_INFO,"PSS - Ready\n");
		} state idle
	} 


	state moving {
		/* from move, moving */
		
		when(delay(moveTimeout)) {
			raiseLowerStat = RAISE_LOWER_TIMEOUT;
			pvPut(raiseLowerStat);
			strcpy(mess, "Timeout");
			pvPut(mess);
			gemLogMsg(GEMLOG_ERR,"PSS - Timeout, aborting sequence\n");
	  	} state idle
		
		when(overload == ALARM_FLAG) {
			pvPut(eStop);
			raiseLowerStat = RAISE_LOWER_OVERLOAD;
			pvPut(raiseLowerStat);
			strcpy(mess, "Overload");
			pvPut(mess);
			gemLogMsg(GEMLOG_ERR,"PSS - Overload, aborting sequence\n");
	  	} state idle
		
 		when(efTest(triggered) && efTest(evt_ilockLCoverload)) {
			efClear(triggered);
         		efClear(evt_ilockLCoverload);
			raiseLowerStat = RAISE_LOWER_OVERLOAD;
			pvPut(raiseLowerStat);
         		strcpy(mess, "LC overload (585 RL)");
			pvPut(mess);
			gemLogMsg(GEMLOG_NOTICE,"PSS - LC overload (585 log RL)\n");
	  	} state idle
		
 		when(efTest(triggered) && efTest(evt_ilockOvertravel)) {
			efClear(triggered);
         		efClear(evt_ilockOvertravel);
			raiseLowerStat = RAISE_LOWER_OVERLOAD;
			pvPut(raiseLowerStat);
         		strcpy(mess, "overtravel");
			pvPut(mess);
			gemLogMsg(GEMLOG_NOTICE,"PSS - overtravel\n");
	  	} state idle
 
 		when(efTest(triggered)) {
			efClear(triggered);
         		strcpy(mess, "PSS - system already active");
			pvPut(mess);
			gemLogMsg(GEMLOG_NOTICE,"PSS - System active, please wait\n");
	  	} state moving
      
		when(!motorsMoving) {
		/* there is a bug here that means if no motors start to move */
		/* we never achieve a time out!				     */
		gemLogMsg(GEMLOG_DEBUG,"PSS - no motors started moving\n");
		} state busy
	}

	state coarsePositioning {
		/* from move */

		when(fabs(zError) < coarseTolerance) {
		   posSrc = PSS_DEFN_CMD;
		   pvPut(posSrc);
		   raiseLowerStat = RAISE_LOWER_FINE_POSITIONING;
	           pvPut(raiseLowerStat);
		   strcpy(mess, "Fine Positioning");
		   pvPut(mess);
		   gemLogMsg(GEMLOG_INFO,"PSS - Fine Positioning\n");
	  	} state finePositioning

		when(efTest(triggered)) {
		   efClear(triggered);
		   raiseLowerStat = RAISE_LOWER_BUSY;
	           pvPut(raiseLowerStat);
		} state busy
	}

	state finePositioning {
		/* from coarsePositioning */

		when(pssInPosition) {
		   raiseLowerCmd = RAISE_LOWER_IDLE;
	           pvPut(raiseLowerCmd);
		   strcpy(mess, "Ready");
		   pvPut(mess);
			gemLogMsg(GEMLOG_INFO,"PSS - Ready\n");
	  	} state idle

		when(efTest(triggered)) {
		   efClear(triggered);
		   raiseLowerStat = RAISE_LOWER_BUSY;
	           pvPut(raiseLowerStat);
		} state busy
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

		 


			
