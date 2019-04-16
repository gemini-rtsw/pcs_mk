program cmdPark

/********************************************************************
 *+
 * Module Name:
 *   cmdPark.stpp
 *
 * Description:
 *   PCS PARK command processing state program
 *   Parks and unparks M1, sequencing the PSS, APSS and aOS subsystems
 *   It interfaces with these subsystems largely through their own
 *   SNL programs. 
 *   It also looks after recovery from interlock situations
 *
 * See Also:
 *   cmdPark.sch, the PSS, APSS and AOS subsystems, and the
 *   pssRaiseLower.stpp, aoControl.stpp and apssInfDef.stpp
 *   state machines.
 *
 *-
 * RCSID:
 *   $Id: cmdPark.st,v 1.11 2013/11/15 02:39:13 gemvx Exp $
 *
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

%%#include <epicsAssert.h>
%%#include <epicsThread.h>
%%#include <menuCarstates.h>
%%#include "m1commands.h"
#include "m1defines.h"
%%#include "gemLogMsg.h"


/*
 * Declarations & Definitions
 */

/* Pre-processor Macros */

#define equal(a,b,tol)   (fabs((a)-(b))<(tol))



/* PARK CAD interface */

double parkTrigger;
assign parkTrigger to "{top}cmd:parkTrig";
monitor parkTrigger;
evflag parkCommand;
sync parkTrigger parkCommand;

int parkParameter;
assign parkParameter to "{top}park.VALB";
monitor parkParameter;

/* PARK CAR interface */

short parkCar;
assign parkCar to "{top}parkC.IVAL";
string parkMess;
assign parkMess to "{top}parkC.IMSS";
string parkOMess;
assign parkOMess to "{top}parkC.OMSS";


/* Interlock Status */

short ilockTopple;
assign ilockTopple to "{top}cmd:topple";
monitor ilockTopple;

short ilockQuake;
assign ilockQuake to "{top}cmd:quake";
monitor ilockQuake;

short ilockEstop;
assign ilockEstop to "{top}cmd:estop";
monitor ilockEstop;

short ilockService;
assign ilockService to "{top}cmd:service";
monitor ilockService;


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

int pcsRefillProc;
assign pcsRefillProc to "{top}refill.PROC";
double pcsRefillState;
assign pcsRefillState to "{top}refill.A";

/* Mirror Position & Rotation */

double xPosition;
assign xPosition to "{top}pss:PosnTx";
monitor xPosition;

double yPosition;
assign yPosition to "{top}pss:PosnTy";
monitor yPosition;

double zPosition;
assign zPosition to "{top}pss:PosnTz";
monitor zPosition;

double xRotation;
assign xRotation to "{top}pss:PosnRx";
monitor xRotation;

double yRotation;
assign yRotation to "{top}pss:PosnRy";
monitor yRotation;

double zRotation;
assign zRotation to "{top}pss:PosnRz";
monitor zRotation;


/* Position Sensor diagnostics */

float positionDiag1;
assign positionDiag1 to "{top}pss:posnSensrDiagn1";
monitor positionDiag1;

float positionDiag2;
assign positionDiag2 to "{top}pss:posnSensrDiagn2";
monitor positionDiag2;

float positionDiag1_max;
assign positionDiag1_max to "{top}park:posnDiag1:max";
monitor positionDiag1_max;

float positionDiag2_max;
assign positionDiag2_max to "{top}park:posnDiag2:max";
monitor positionDiag2_max;


/* Mirror Position & Rotation when parked */

double xPosition_parked;
assign xPosition_parked to "{top}park:xPosn:parked";
monitor xPosition_parked;

double yPosition_parked;
assign yPosition_parked to "{top}park:yPosn:parked";
monitor yPosition_parked;

double xRotation_parked;
assign xRotation_parked to "{top}park:xRotn:parked";
monitor xRotation_parked;

double yRotation_parked;
assign yRotation_parked to "{top}park:yRotn:parked";
monitor yRotation_parked;

double zRotation_parked;
assign zRotation_parked to "{top}park:zRotn:parked";
monitor zRotation_parked;


/* Position & Rotation tolerances */

double xPosition_tolerance;
assign xPosition_tolerance to "{top}park:xPosn:tol";
monitor xPosition_tolerance;

double yPosition_tolerance;
assign yPosition_tolerance to "{top}park:yPosn:tol";
monitor yPosition_tolerance;

double xRotation_tolerance;
assign xRotation_tolerance to "{top}park:xRotn:tol";
monitor xRotation_tolerance;

double yRotation_tolerance;
assign yRotation_tolerance to "{top}park:yRotn:tol";
monitor yRotation_tolerance;

double zRotation_tolerance;
assign zRotation_tolerance to "{top}park:zRotn:tol";
monitor zRotation_tolerance;


/* Z position limits for Down & Up comparisons */

double zPosition_down;
assign zPosition_down to "{top}park:zPosn:down";
monitor zPosition_down;

double zPosition_up;
assign zPosition_up to "{top}park:zPosn:up";
monitor zPosition_up;


/* Min & Max sensor positions */

double xPosition_min;
assign xPosition_min to "{top}park:xPosn:min";
monitor xPosition_min;

double yPosition_min;
assign yPosition_min to "{top}park:yPosn:min";
monitor yPosition_min;

double zPosition_min;
assign zPosition_min to "{top}park:zPosn:min";
monitor zPosition_min;

double xPosition_max;
assign xPosition_max to "{top}park:xPosn:max";
monitor xPosition_max;

double yPosition_max;
assign yPosition_max to "{top}park:yPosn:max";
monitor yPosition_max;

double zPosition_max;
assign zPosition_max to "{top}park:zPosn:max";
monitor zPosition_max;


/* Load on Axial supports due to the weight of the Mirror */

double axialLoad;
assign axialLoad to "{top}axialLoad";
monitor axialLoad;


/* Load expected when retracted & extended */

double axialLoad_retracted;   /* Maximum value */
assign axialLoad_retracted to "{top}park:axLoad:down";
monitor axialLoad_retracted;

double axialLoad_extended;   /* Minimum value */
assign axialLoad_extended to "{top}park:axLoad:up";
monitor axialLoad_extended;


/* Load taken by the air-bag (from APSS sensor readings) */

double apssLoad;
assign apssLoad to "{top}apssLoad";
monitor apssLoad;

/* APSS Manual Demand */

double apssManDmd;
assign apssManDmd to "{top}park:apssManDmd";
monitor apssManDmd;

int bagMode;
assign bagMode to "{top}apss:outSel";

double bagManDmd;
assign bagManDmd to "{top}apss:Pairbag.H";

/* Weight of the mirror */

double mirrorWeight;
assign mirrorWeight to "{top}apss:mirrorWeight";
monitor mirrorWeight;

double mirrorWeight_tolerance;
assign mirrorWeight_tolerance to "{top}park:m1weight:tol";
monitor mirrorWeight_tolerance;



/* PSS Demand & Status */

short pssInPosition;
assign pssInPosition to "{top}pss:inPosnBO";
monitor pssInPosition;
evflag pssInPosFlag;
sync pssInPosition pssInPosFlag;

short pssCmd;
assign pssCmd to "{top}pss:raiseLower";
monitor pssCmd;

short pssStatus;
assign pssStatus to "{top}pss:raiseLowerStatus";
monitor pssStatus;


double apss;
assign apss to "{top}apssInflate";

short apssStatus;
assign apssStatus to "{top}apss:ctrlStatus";
monitor apssStatus;


/* APSS Demand Progress */

float apssStart_delay;
assign apssStart_delay to "{top}park:apssStart:time";
monitor apssStart_delay;

short apssOvertravel;
assign apssOvertravel to "{top}apss:cutOut";
monitor apssOvertravel;

/* aos Demand and status */
short aos;
assign aos to "{top}aosOn";
monitor aos;

short aosStatus;
assign aosStatus to "{top}aos:ctrlStatus"; 
monitor aosStatus;

short useAos;
assign useAos to "{top}park:useAos";
monitor useAos;


/* Center Fine Cylinders */

int centerStartProc;
assign centerStartProc to "{top}pssCenterFine.PROC";


/* Park system status */

short parkAlarm;
assign parkAlarm to "{top}park:alarm";

string parkState;
assign parkState to "{top}park:stateNow";

string lastState;
assign lastState to "{top}park:lastState";

#define ON_ENTRY(state) when(strcmp(parkState, state))
#define SHOW(state) strcpy(lastState, parkState); \
   strcpy(parkState, state); \
   pvPut(parkState); \
   pvPut(lastState)


/* State action timeouts */

float realigning_timeout;
assign realigning_timeout to "{top}park:realign:time";
monitor realigning_timeout;

float raising_timeout;
assign raising_timeout to "{top}park:raise:time";
monitor raising_timeout;

float postParking_timeout;
assign postParking_timeout to "{top}park:postPark:time";
monitor postParking_timeout;

float preParking_timeout;
assign preParking_timeout to "{top}park:prePark:time";
monitor preParking_timeout;

float lowering_timeout;
assign lowering_timeout to "{top}park:lower:time";
monitor lowering_timeout;


ss cmdPark {
   
/********************************************************************
 * boot
 ********************************************************************/
   
   state boot {
      when () {
         %%strcpy(parkState, "boot");   /* pvPut here is pointless */
         efClear(parkCommand);
         efClear(evt_ilockOvertravel);
         efClear(evt_ilockLCoverload);
         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);
      } state initialising
   }
    

/********************************************************************
 * initialising
 ********************************************************************/
    state initialising {
      ON_ENTRY("initialising") {
         SHOW("initialising");
         gemLogMsg(GEMLOG_DEBUG,"PCS - initialising\n");
         %%parkAllowed = ALLOW_NONE;
      } state initialising
   
      when ((axialLoad <= axialLoad_retracted) &&
         (fabs(positionDiag1) < positionDiag1_max) &&
         (fabs(positionDiag2) < positionDiag2_max) &&
         (zPosition <= zPosition_down) &&
          equal(xPosition, xPosition_parked, xPosition_tolerance) &&
          equal(yPosition, yPosition_parked, yPosition_tolerance) &&
         equal(xRotation, xRotation_parked, xRotation_tolerance) &&
         equal(yRotation, yRotation_parked, yRotation_tolerance) &&
         equal(zRotation, zRotation_parked, zRotation_tolerance)) {
      } state parked
   
      when ((axialLoad + apssLoad >= axialLoad_extended) &&
         (fabs(positionDiag1) < positionDiag1_max) &&
         (fabs(positionDiag2) < positionDiag2_max) &&
         (zPosition >= zPosition_up)) {
      } state stopped
   
   
      /* Not convinced if this condition is right ... */
       when ((fabs(positionDiag1) < positionDiag1_max) &&
          (fabs(positionDiag2) < positionDiag2_max) &&
         (xPosition >= xPosition_min) && (xPosition <= xPosition_max) &&
          (yPosition >= yPosition_min) && (yPosition <= yPosition_max) &&
          (zPosition >= zPosition_min) && (zPosition <= zPosition_max)) {
      } state misaligned
   
      when (/* you walk through a storm */) {
         gemLogMsg(GEMLOG_ERR,"PCS - you walk through a storm\n");
         /* hold your head up high, */
         /* and don't be afraid of the dark */
         /* We got here because current position doesn't make sense */
         /* Or position sensor diagnostics are showing a problem    */
      } state fault
      
   }
    
/********************************************************************
 * misaligned
 ********************************************************************/

   state misaligned {
      ON_ENTRY("misaligned") {
         SHOW("misaligned");
         %%parkAllowed = ALLOW_PARK;
         %%parkAlarm = ON;
         pvPut(parkAlarm);
         %%strncpy(parkMess, "Supports uninitialised (misaligned)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Supports uninitialised (misaligned)\n");
      } state misaligned
   
   
      when (ilockQuake | ilockEstop | ilockService) {
      
      } state interlocked

      when (efTest(evt_ilockOvertravel)) {
          efClear(evt_ilockOvertravel);
          pssCmd = RAISE_LOWER_IDLE;
          pvPut(pssCmd);
          apss = APSS_CTRL_DEFLATE;
          pvPut(apss);
          aos = AOS_OFF;
          pvPut(aos);  
          %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
          %%parkCar = menuCarstatesERROR;
          pvPut(parkMess);
          pvPut(parkCar);
          gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
          efClear(evt_ilockLCoverload);
          pssCmd = RAISE_LOWER_IDLE;
          pvPut(pssCmd);
          aos = AOS_OFF;
          pvPut(aos);  
          %%strncpy(parkMess, "PCS - LC overload (499)", MAX_STRING_SIZE);
          %%parkCar = menuCarstatesERROR;
          pvPut(parkMess);
          pvPut(parkCar);
          gemLogMsg(GEMLOG_ERR,"PCS - LC overload (499 log) \n");
      } state manualMode

      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkCar);
         strcpy(parkMess, "Not allowed. PARK first");
         pvPut(parkMess);
         gemLogMsg(GEMLOG_ERR,"PCS - Not allowed. PARK first\n");
      } state misaligned

      when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK);
         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);
      } state realigning
   
   }

/********************************************************************
 * realigning
 ********************************************************************/

   state realigning {
      ON_ENTRY("realigning") {
         SHOW("realigning");
         gemLogMsg(GEMLOG_INFO,"PCS - realigning\n"); 
         %%parkAllowed = ALLOW_PARK;                  
         pssCmd = RAISE_LOWER_RAISE;                  
         pvPut(pssCmd);                               
      } state realigning                               
   
   
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked
   

      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (563)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (563 log)\n");
      } state manualMode
   
      when (pssStatus == RAISE_LOWER_FINE_POSITIONING) {
      } state preParking
   
      when ((pssStatus == RAISE_LOWER_TIMEOUT) || (pssStatus == RAISE_LOWER_OVERLOAD)) {
         %%strncpy(parkMess, "Error raising mirror (realigning)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error raising mirror (realigning)\n");
      } state manualMode
   
      when (apssOvertravel) {
         %%strncpy(parkMess, "Overtravel abort (realigning)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Overtravel abort (realigning)\n");
      } state manualMode


      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);
         /* As you were */
      } state realigning


      when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK);
      } state realigning
    
   }
    
/********************************************************************
 * fault
 ********************************************************************/

   state fault {
      ON_ENTRY("fault") {
         SHOW("fault");
         %%parkAllowed = ALLOW_PARK;
         %%parkAlarm = ON;
         pvPut(parkAlarm);
         %%strncpy(parkMess, "Supports problem (fault)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Supports problem (fault)\n");
      } state fault
   
   
      when (ilockTopple && aos == ON) {
         aos = AOS_OFF;
         pvPut(aos);
      } state fault
   
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked


      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (651)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (651 log)\n");
      } state manualMode


      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);

         %%parkCar = menuCarstatesERROR;
         pvPut(parkCar);
         strcpy(parkMess, "Not allowed. PARK first");
         pvPut(parkMess);
         gemLogMsg(GEMLOG_ERR,"PCS - Not allowed. PARK first\n");
      } state fault


      when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK);

         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);

         gemLogMsg(GEMLOG_INFO,"PCS - will initialise\n");
         %%epicsThreadSleep(0.5);

         %%parkCar = menuCarstatesIDLE;
         pvPut(parkCar);
      } state initialising
      
   }
    
/********************************************************************
 * stopped
 ********************************************************************/

   state stopped {
      ON_ENTRY("stopped") {
         SHOW("stopped");
         %%parkAllowed = ALLOW_BOTH;
         %%parkCar = menuCarstatesIDLE;
         pvPut(parkCar);
      } state stopped
   
   
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked
   

      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (720 log)\n");
      } state manualMode
   
      when (efTest(parkCommand) &&
         (parkParameter == UNPARK)) {
         efClear(parkCommand);

         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);
      } state raising
   
      when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK);

         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);
      } state turningOffAos
   }
    
/********************************************************************
 * interlocked
 ********************************************************************/

   state interlocked  {
      ON_ENTRY("interlocked") {
         SHOW("interlocked");

         %%parkAllowed = ALLOW_NONE;

         aos  = AOS_OFF;
         pvPut(aos);

         if (parkCar == menuCarstatesBUSY) {
            %%strncpy(parkMess, "Command aborted (interlocked)", MAX_STRING_SIZE);
            %%parkCar = menuCarstatesERROR;
            pvPut(parkMess);
            pvPut(parkCar);
            gemLogMsg(GEMLOG_ERR,"PCS - Command aborted (interlocked)\n");
            }
      } state interlocked
   
/* disable automatic recovery */

/*
 *    when ((!(ilockQuake | ilockEstop | ilockService)) &&
 *           !strcmp("operating",lastState)  ) {
 *        From operating, recover from the interlock,
 *        by going to 'raising' to get everything going again
 *    } state raising
 */

      when (!(ilockQuake | ilockEstop | ilockService)) {
         /* From any other state, recover by going through    */
         /* the initialising state            */
      } state initialising
   }
    
/********************************************************************
 * parked
 ********************************************************************/

   state parked {
      ON_ENTRY("parked") {
         SHOW("parked");
         gemLogMsg(GEMLOG_INFO,"PCS - parked\n");
         %%parkAllowed = ALLOW_BOTH;
         %%parkAlarm = OFF;
         pvPut(parkAlarm);
         %%parkCar = menuCarstatesIDLE;
         pvPut(parkCar);
      } state parked
   
   
      when (ilockQuake | ilockEstop | ilockService) {
         /* We're parked, there can't be anything to do here! */
      } state interlocked
   

      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (816 log) \n");
      } state manualMode
   
      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);
         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);
      } state raising
   
   
      when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK);

         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);

         %%epicsThreadSleep(0.5);
      } state initialising
   }
    
/********************************************************************
 * raising
 ********************************************************************/

    state raising {
      ON_ENTRY("raising") {
         SHOW("raising");
         gemLogMsg(GEMLOG_INFO,"PCS - raising\n");
         %%parkAllowed = ALLOW_BOTH;
	
         pssCmd = RAISE_LOWER_RAISE;
         pvPut(pssCmd);

         /* wait for pss to start */
         %%epicsThreadSleep(0.5);

         /* activate the apss now in parallel */
         /* AWE start the APSS in Manual Mode */
         bagManDmd = apssManDmd;
	 pvPut(bagManDmd);
   	 bagMode = APSS_MANUAL;
   	 pvPut(bagMode);
         apss = APSS_CTRL_INFLATE;
         pvPut(apss);
      } state raising
      
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked
   

      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (888)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (888 log)\n");
      } state manualMode

      when (pssStatus == RAISE_LOWER_COARSE_POSITIONING) {
      /* time to switch the APSS to SERVO mode */
	 %%strncpy(parkMess, "PCS - setting APSS to SERVO", MAX_STRING_SIZE);
         pvPut(parkMess);
   	 bagMode = APSS_SERVO;
   	 pvPut(bagMode);
	 %%epicsThreadSleep(1.0);
      } state raising

      when ((pssStatus == RAISE_LOWER_FINE_POSITIONING) || (pssStatus == RAISE_LOWER_READY)) {
      /* raised */
      /* switch the APSS to SERVO mode, just in case the unpark command was given while already unparked (REL-770, FR-30771) */
	 %%strncpy(parkMess, "PCS - setting APSS to SERVO", MAX_STRING_SIZE);
         pvPut(parkMess);
   	 bagMode = APSS_SERVO;
   	 pvPut(bagMode);
      } state inflating
   
      when ((pssStatus == RAISE_LOWER_TIMEOUT) || (pssStatus == RAISE_LOWER_OVERLOAD)) {
         %%strncpy(parkMess, "Error raising mirror (raising)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error raising mirror (raising)\n");
      } state manualMode
   
      when (apssOvertravel) {
         %%strncpy(parkMess, "Overtravel abort (raising)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Overtravel abort (raising)\n");
      } state manualMode
   
   
      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);
         /* The Lady's not for turning */
      } state raising
   
      when (efTest(parkCommand) && (parkParameter == PARK)) {
         efClear(parkCommand);
         /* U turn if you want to */
      } state preParking


   /* additional check due to the aps sequence started earlier */
   
      when (ilockTopple) {
         %%strncpy(parkMess, "Interlock abort (raising)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Interlock abort (raising)\n");
      } state manualMode
   
   /* NEED TO CHECK FOR PSS FINE POSITIONING TIMEOUT HERE */
   
      when (apssStatus == APSS_CTRL_ERROR) {
         %%strncpy(parkMess, "Error inflating APSS (raising)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error inflating APSS (raising)\n");
      } state manualMode
   }
    
    
/********************************************************************
 * inflating
 ********************************************************************/

   state inflating {
      ON_ENTRY("inflating") {
         SHOW("inflating");
         gemLogMsg(GEMLOG_INFO,"PCS - inflating\n");
         %%parkAllowed = ALLOW_BOTH;
         apss = APSS_CTRL_INFLATE;
         pvPut(apss);
      } state inflating
   
   
      when (ilockTopple) {
         %%strncpy(parkMess, "Interlock abort (inflating)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Interlock abort (inflating)\n");
      } state manualMode
   
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked


      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (1007)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (1007 log) \n");
      } state manualMode

      when ((apssStatus == APSS_CTRL_INFLATED) && (pssStatus == RAISE_LOWER_READY) && (pssInPosition == PSS_INPOSITION)) {
         /* We've arrived Now we can turn on the aos if its needed */
      } state centerFine

      when (efTest(parkCommand) && (parkParameter == PARK)) {
         efClear(parkCommand);
         /* All change please */
      } state preParking
   
      /* NEED TO CHECK FOR PSS FINE POSITIONING TIMEOUT HERE */
   
      when (apssStatus == APSS_CTRL_ERROR) {
         %%strncpy(parkMess, "Error inflating APSS (inflating)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error inflating APSS (inflating)\n");
      } state manualMode
   
      when (apssOvertravel) {
         %%strncpy(parkMess, "Overtravel abort (inflating)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Overtravel abort (inflating)\n");
      } state manualMode
   
   
      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);
         /* As you were */
      } state inflating
   }
    
/********************************************************************
 * centerFine
 ********************************************************************/

   state centerFine {
      ON_ENTRY("centerFine") {
         SHOW("centerFine");
         gemLogMsg(GEMLOG_INFO,"PCS - centerFine\n");
         %%parkAllowed = ALLOW_BOTH;

         centerStartProc = CENTER_START_CENTER;
         pvPut(centerStartProc);

         %%epicsThreadSleep(10.0);    /* I hate code like this, but it's the Gemini way! */

      } state centerFine

      when ((apssStatus == APSS_CTRL_INFLATED) && (pssStatus == RAISE_LOWER_READY) && (parkParameter == UNPARK) && (pssInPosition == PSS_INPOSITION) &&  useAos) {
      } state turningOnAos

      when ((apssStatus == APSS_CTRL_INFLATED) && (pssStatus == RAISE_LOWER_READY) && (parkParameter == UNPARK) && (pssInPosition == PSS_INPOSITION) && !useAos) {
      } state operating

      when ((apssStatus == APSS_CTRL_INFLATED) && (pssStatus == RAISE_LOWER_READY) && (parkParameter == PARK) && (pssInPosition == PSS_INPOSITION)) {
      } state preParking

      when(delay(3 * 60)) {
         %%strncpy(parkMess, "Timeout centering fine cylinders.", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Timeout centering fine cylinders\n");
      } state fault
  }

/********************************************************************
 * turningOnAos
 ********************************************************************/

   state turningOnAos {
      ON_ENTRY("turningOnAos") {
         SHOW("turningOnAos");
         gemLogMsg(GEMLOG_INFO,"PCS - turning AOS on\n");
         /* should really be able to park from here but its a bit      */
         /* tricky. Must allow aos to switch on before you can switch  */
         /* it off! For the moment just disallow parking in this state */
         %%parkAllowed = ALLOW_UNPARK;
         aos = AOS_ON;
         pvPut(aos);
         /* wait for aos to start changing state */
         %%epicsThreadSleep(0.5);
      } state turningOnAos

      when (aosStatus == AOS_ERROR) {
         /* park alarm would otherwise force to park the system ...
          *        %%parkAlarm = ON;
          *        pvPut(parkAlarm);
          */
         %%strncpy(parkMess, "Error turning aos on (turningOnAos)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error turning aos on (turningOnAos)\n");
         /* previously was manualMode - safe to ignore */
      } state operating
      
      when (ilockTopple) {
         aos = AOS_OFF;
         pvPut(aos);
      } state turningOnAos
   
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked


      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (1144)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (1144 log)\n");
      } state manualMode

   
      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);
         /* As you were */
      } state turningOnAos
   
      when(delay(45) && (aosStatus != AOS_ON)) {
         /* Something went wrong */
         %%strncpy(parkMess, "Timeout turning aos on", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Timeout turning aos on\n");
         /* previously was manualMode - safe to ignore */
      } state operating
       
   
      when (aosStatus == AOS_ON) {
         /* Success */
      } state operating
   }
    
/********************************************************************
 * operating
 ********************************************************************/

   state operating {
      ON_ENTRY("operating") {
         SHOW("operating");
         gemLogMsg(GEMLOG_INFO,"PCS - operating\n");
         %%parkAllowed = ALLOW_BOTH;
       
         %%parkCar = menuCarstatesIDLE;
         pvPut(parkCar);
      
         /* triggers archiving of volumes */
         pcsRefillState=1;
         pvPut(pcsRefillState);
         pcsRefillProc=1;
         pvPut(pcsRefillProc);      
      } state operating
   
   
      when (ilockTopple && (aosStatus == AOS_ON)) {
         aos = AOS_OFF;
         pvPut(aos);
         /* Delay so we don't lock up the system */
         %%epicsThreadSleep(0.5);
         pcsRefillState=0;
         pvPut(pcsRefillState);
      } state operating
   
      when (ilockQuake | ilockEstop | ilockService) {
         pcsRefillState=0;
         pvPut(pcsRefillState);
      } state interlocked
   

      when (efTest(evt_ilockOvertravel)) {
         pcsRefillState=0;
         pvPut(pcsRefillState);
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         pcsRefillState=0;
         pvPut(pcsRefillState);
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (1234)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (1234 log) \n");
      } state manualMode

   
      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         /* relog the volume */
         pcsRefillState=1;
         pvPut(pcsRefillState);
         pcsRefillProc=1;
         pvPut(pcsRefillProc);

         efClear(parkCommand);
         /* As you were */
      } state operating

      when (efTest(parkCommand)) {
         pcsRefillState=0;
         pvPut(pcsRefillState);
         efClear(parkCommand);
         %%assert(parkParameter == PARK); 
       
         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);
      } state turningOffAos
   }
    
/********************************************************************
 * turningOffAos
 ********************************************************************/

   state turningOffAos {
      ON_ENTRY("turningOffAos") {
         SHOW("turningOffAos");
         gemLogMsg(GEMLOG_INFO,"PCS - turning AOS off\n");
         %%parkAllowed = ALLOW_BOTH;
       
         aos = AOS_OFF;
         pvPut(aos);
         /* wait for pss to start changing state*/
         %%epicsThreadSleep(0.5);
      } state turningOffAos
   
      when (aosStatus == AOS_ERROR) {
         %%strncpy(parkMess, "Error turning aos off (turningOffAos)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error turning aos off (turningOffAos)\n");
      } state manualMode
   
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked


      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (1313)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (1313 log)\n");
      } state manualMode


      when (efTest(parkCommand) && (parkParameter == UNPARK) && (aosStatus != AOS_OFF)) {
         /*Wait until we have turned the aos off before turning it on again*/
         /* Delay so we don't lock up the system */
         %%epicsThreadSleep(0.5);
      } state turningOffAos

      when (efTest(parkCommand) && (parkParameter == UNPARK) && (aosStatus == AOS_OFF)) {
         /* aos is off so we can turn it on again*/
         efClear(parkCommand);
         /* About turn */   

      } state turningOnAos

      when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK); 
         /* As you were */
      } state turningOffAos

      when (aosStatus == AOS_OFF) {
         /* Success. Going down */
      } state centerFine
   }
    
/********************************************************************
 * preParking
 ********************************************************************/

   state preParking {
      ON_ENTRY("preParking") {
         SHOW("preParking");
         gemLogMsg(GEMLOG_INFO,"PCS - pre-parking\n");
         pssCmd = RAISE_LOWER_LOWER;
         pvPut(pssCmd);
         /* delay so that pss can start */
         %%epicsThreadSleep(0.5);

      } state preParking


      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked



      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (1387)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (1387 log) \n");
      } state manualMode


      when (efTest(parkCommand) && (parkParameter == UNPARK) && (parkAlarm == OFF)) {
         efClear(parkCommand);
         /* Fickle user! */
      } state raising


      when (pssStatus == RAISE_LOWER_READY /*parked*/) {
      } state deflating

      when ((pssStatus == RAISE_LOWER_TIMEOUT) || (pssStatus == RAISE_LOWER_OVERLOAD)) {
         %%strncpy(parkMess, "Error lowering mirror (preParking)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error lowering mirror (preParking)\n");
      } state manualMode


      when (efTest(parkCommand) && (parkParameter == PARK)) {
         efClear(parkCommand);
         /* Carry on as we were */
      } state preParking
   }
    
/********************************************************************
 * deflating
 ********************************************************************/

   state deflating {
      ON_ENTRY("deflating") {
         SHOW("deflating");
         gemLogMsg(GEMLOG_INFO,"PCS - deflating\n");
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
      } state deflating


      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked


      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (1457)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (1457 log)\n");
      } state manualMode

      when (apssStatus == APSS_CTRL_DEFLATED) {
      } state parked

      when (apssStatus == APSS_CTRL_ERROR) {
         %%strncpy(parkMess, "Error deflating air-bag (deflating)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - Error deflating air-bag (deflating)\n");
      } state manualMode

      when (efTest(parkCommand) &&
         (parkParameter == UNPARK) &&
         (parkAlarm == OFF)) {
         efClear(parkCommand);
         /* What a time to change your mind! */
      } state raising

      when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK);
         /* Carry on as before */
      } state deflating
   }
    
/********************************************************************
 * manualMode
 ********************************************************************/

   state manualMode {
      ON_ENTRY("manualMode") {
         SHOW("manualMode");
         gemLogMsg(GEMLOG_NOTICE,"PCS - manual mode\n");
         %%parkAllowed = ALLOW_PARK;

         %%parkAlarm = ON;
         pvPut(parkAlarm);

      } state manualMode

      when (ilockTopple && aos == AOS_ON) {
         aos = AOS_OFF;
         pvPut(aos);
      } state manualMode

      when (efTest(evt_ilockOvertravel)) {
         efClear(evt_ilockOvertravel);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         apss = APSS_CTRL_DEFLATE;
         pvPut(apss);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - overtravel", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - overtravel\n");
      } state manualMode

      when (efTest(evt_ilockLCoverload)) {
         efClear(evt_ilockLCoverload);
         pssCmd = RAISE_LOWER_IDLE;
         pvPut(pssCmd);
         aos = AOS_OFF;
         pvPut(aos);  
         %%strncpy(parkMess, "PCS - LC overload (1530)", MAX_STRING_SIZE);
         %%parkCar = menuCarstatesERROR;
         pvPut(parkMess);
         pvPut(parkCar);
         gemLogMsg(GEMLOG_ERR,"PCS - LC overload (1530 log)\n");
      } state manualMode
      
      when (ilockQuake | ilockEstop | ilockService) {
      } state interlocked

      when (efTest(parkCommand) && (parkParameter == UNPARK)) {
         efClear(parkCommand);

         %%parkCar = menuCarstatesERROR;
         pvPut(parkCar);
         strcpy(parkMess, "Not allowed. PARK first");
         pvPut(parkMess);
         gemLogMsg(GEMLOG_ERR,"PCS - Not allowed. PARK first\n");
         } state manualMode

         when (efTest(parkCommand)) {
         efClear(parkCommand);
         %%assert(parkParameter == PARK);
         %%parkCar = menuCarstatesBUSY;
         pvPut(parkCar);
      } state preParking
   }


/********************************************************************
 * la fin
 ********************************************************************/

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
