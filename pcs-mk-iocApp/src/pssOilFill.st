program pssOilFill

%{
static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: pssOilFill.st,v 1.3 2001/09/07 22:10:07 mbec Exp $"};
}%
/********************************************************************
 *+
 * Module Name:
 *	pssOilFil.stpp
 *
 * Description:
 *	This file contains an SNL program that fills the pcs hydraulic 
 *	system with oil.
 *
 *-
 *
 * $Log: pssOilFill.st,v $
 * Revision 1.3  2001/09/07 22:10:07  mbec
 * checking in 3.13
 *
 * Revision 1.1  2001/09/04 20:30:48  mbec
 * *** empty log message ***
 *
 * Revision 1.3  2000/09/26 19:35:33  mbec
 * bring code up to date with the autofill command
 *
 * Revision 1.1  2000/09/26 02:51:02  mbec
 * V1-6-5 25 September 2000 - MBEC
 * 	renamed the new files so that they do not get compiled bu default
 * 	when running gmake.
 *
 * Revision 1.1  2000/09/26 00:54:52  mbec
 * cutting V1-6-4 release
 *
 * Revision 1.1  2000/02/02 02:28:47  jmaclean
 * Initial version - development
 *
 *
 *
 ********************************************************************/

/* Includes */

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

/*
 * Declarations & Definitions
 */
#define NR_AXAIL_FILL_VALVES       12
#define NR_AXAIL_VENT_VALVES        4
#define NR_LATERAL_FILL_VALVES      6
#define NR_LATERAL_VENT_VALVES      6
#define NR_AXIAL_ACC_FILL_VALVES    1
#define NR_AXIAL_ACC_VENT_VALVES    1
#define NR_ACCUMULATOR_VLAVES       6

#define NR_AXIAL_ACC_PRESS_SNSRS    3
#define NR_AXIAL_PRESS_SNSRS        6
#define NR_LAT_PRESS_SNSRS          6

#define VALVE_DELAY                 3   /* Delay (s) for valves to operate */

#define PRESSURISED                20   /* Hydraulic pressure (psi) at */
                                        /* which system is pressurised */	
#define PRESSURISE_TIMEOUT         60   /* time (s) for system to pressurise*/
#define PAUSE_DELAY                 1   /* Delay in seconds */

#define PUMP_ON                     0   /* Oil pump control */
#define PUMP_OFF                    1   

#define START_FILL                  1  /* Fill command */
#define STOP_FILL                   0  

/* Pre-processor Macros */
#define equal(a,b,tol)	(fabs((a)-(b))<(tol))

/* Fill 'command' and status interface */
double fillCmd;
assign fillCmd to "{top}pss:fill";
monitor fillCmd;
evflag triggered;
sync   fillCmd triggered;

/*double fillStat; */
/*assign fillStat to "{top}pss:fillStatus"; */
string mess;
assign mess to "{top}pss:fillStatusMsg";

/* Fill Pump control */
short oilPump;
assign oilPump to "{top}pssOilPump";

/* Axial Fill valve control */
short axialFillValve[NR_AXAIL_FILL_VALVES];
assign axialFillValve[0] to   "{top}pss:fill:fill1";   /* Axial MC 1 */
assign axialFillValve[1] to   "{top}pss:fill:fill2";   /* Axial MC 2 */
assign axialFillValve[2] to   "{top}pss:fill:fill3";   /* Axial MC 3 */
assign axialFillValve[3] to   "{top}pss:fill:fill4";   /* Axial MC 4 */
assign axialFillValve[4] to   "{top}pss:fill:fill5";   /* Axial MC 5 */
assign axialFillValve[5] to   "{top}pss:fill:fill6";   /* Axial MC 6 */
assign axialFillValve[6] to   "{top}pss:fill:fill7";   /* Axial Zone 1 */
assign axialFillValve[7] to   "{top}pss:fill:fill8";   /* Axial Zone 2 */
assign axialFillValve[8] to   "{top}pss:fill:fill9";   /* Axial Zone 3 */
assign axialFillValve[9] to   "{top}pss:fill:fill10";  /* Axial Zone 4 */
assign axialFillValve[10] to  "{top}pss:fill:fill11";  /* Axial Zone 5 */
assign axialFillValve[11] to  "{top}pss:fill:fill12";  /* Axial Zone 6 */

/* Axial fill valve status */
short axialFillValveStat[NR_AXAIL_FILL_VALVES];
assign axialFillValveStat[0] to	"{top}MCB005:Ch1SolRbk";   /* Axial MC 1 */
assign axialFillValveStat[1] to	"{top}MCB006:Ch1SolRbk";   /* Axial MC 2 */
assign axialFillValveStat[2] to	"{top}MCB010:Ch1SolRbk";   /* Axial MC 3 */
assign axialFillValveStat[3] to	"{top}MCB027:Ch1SolRbk";   /* Axial MC 4 */
assign axialFillValveStat[4] to	"{top}MCB031:Ch1SolRbk";   /* Axial MC 5 */
assign axialFillValveStat[5] to	"{top}MCB032:Ch1SolRbk";   /* Axial MC 6 */
assign axialFillValveStat[6] to	"{top}ANB118:binDmdRbk1";  /* Axial Zone 1 */
assign axialFillValveStat[7] to	"{top}ANB118:binDmdRbk2";  /* Axial Zone 2 */
assign axialFillValveStat[8] to	"{top}ANB119:binDmdRbk1";  /* Axial Zone 3 */
assign axialFillValveStat[9] to	"{top}ANB119:binDmdRbk2";  /* Axial Zone 4 */
assign axialFillValveStat[10] to "{top}ANB120:binDmdRbk1";  /* Axial Zone 5 */
assign axialFillValveStat[11] to "{top}ANB120:binDmdRbk2";  /* Axial Zone 6 */
monitor axialFillValveStat;


/* Axial vent valve control                                             */
/* To fill the axial system we only open the inter-sector vent valves   */
/* To BLEED the axials you would open valves #32 and #24 as well        */
short axialVentValve[NR_AXAIL_VENT_VALVES];
assign axialVentValve[0] to "{top}pss:fill:vent1"; /* Axial zone 1 - 2 */
assign axialVentValve[1] to "{top}pss:fill:vent2"; /* Axial zone 2 - 3 */
assign axialVentValve[2] to "{top}pss:fill:vent3"; /* Axial zone 6 - 5 */
assign axialVentValve[3] to "{top}pss:fill:vent4"; /* Axial zone 5 - 4 */

/* Axial vent valve status */
short axialVentValveStat[NR_AXAIL_VENT_VALVES];
assign axialVentValveStat[0] to "{top}ANB003:binDmdRbk1"; /* Axial zone 1 - 2 */
assign axialVentValveStat[1] to "{top}PNB012:binDmdRbk1"; /* Axial zone 2 - 3 */
assign axialVentValveStat[2] to "{top}ANB011:binDmdRbk1"; /* Axial zone 6 - 5 */
assign axialVentValveStat[3] to "{top}PNB025:binDmdRbk1"; /* Axial zone 5 - 4 */
monitor axialVentValveStat;


/* Lateral fill valve control */
short lateralFillValve[NR_LATERAL_FILL_VALVES];
assign lateralFillValve[0] to	"{top}pss:fill:fill13";	/* -X Lat accum. */
assign lateralFillValve[1] to	"{top}pss:fill:fill14";	/* +X Lat accum. */
assign lateralFillValve[2] to	"{top}pss:fill:fill15";	/* +X Lat MC     */
assign lateralFillValve[3] to	"{top}pss:fill:fill16";	/* -X Lat MC     */
assign lateralFillValve[4] to	"{top}pss:fill:fill17";	/* +X definer MC */
assign lateralFillValve[5] to	"{top}pss:fill:fill18";	/* -X definer MC */

/* Lateral fill valve status */
short lateralFillValveStat[NR_LATERAL_FILL_VALVES];
assign lateralFillValveStat[0] to "{top}ANB085:binDmdRbk1"; /* -X Lat accum.*/
assign lateralFillValveStat[1] to "{top}ANB085:binDmdRbk2"; /* +X Lat accum.*/
assign lateralFillValveStat[2] to "{top}ANB086:binDmdRbk1"; /* +X Lat MC    */
assign lateralFillValveStat[3] to "{top}ANB086:binDmdRbk2"; /* -X Lat MC    */
assign lateralFillValveStat[4] to "{top}ANB088:binDmdRbk1"; /* +X definer MC */
assign lateralFillValveStat[5] to "{top}ANB088:binDmdRbk2"; /* -X definer MC */
monitor lateralFillValveStat;


/* Lateral vent valve control                                   */
/* Lateral vent valves must be open for filling AND bleeding    */
short lateralVentValve[NR_LATERAL_VENT_VALVES];
assign lateralVentValve[0] to	"{top}pss:fill:vent5";     /* -X lat accum. */
assign lateralVentValve[1] to	"{top}pss:fill:vent6";     /* +X lat MC     */
assign lateralVentValve[2] to	"{top}pss:fill:vent8";     /* +X lat accum. */
assign lateralVentValve[3] to	"{top}pss:fill:vent10";    /* -X lat MC     */
assign lateralVentValve[4] to	"{top}pss:fill:vent12";    /* +X definer MC */
assign lateralVentValve[5] to	"{top}pss:fill:vent11";    /* -X definer MC */

/* Lateral vent valve status 													*/
short lateralVentValveStat[NR_LATERAL_VENT_VALVES];
assign lateralVentValveStat[0] to "{top}ANB101:binDmdRbk1"; /* -X lat accum. */
assign lateralVentValveStat[1] to "{top}ANB101:binDmdRbk2";	/* +X lat MC     */
assign lateralVentValveStat[2] to "{top}ANB102:binDmdRbk1";	/* +X lat accum. */
assign lateralVentValveStat[3] to "{top}ANB103:binDmdRbk1";	/* -X lat MC     */
assign lateralVentValveStat[4] to "{top}ANB104:binDmdRbk1";	/* +X definer MC */
assign lateralVentValveStat[5] to "{top}ANB104:binDmdRbk2";	/* -X definer MC */
monitor lateralVentValveStat;


/* Axial Accumulator fill valve control */
short axialAccFillValve[NR_AXIAL_ACC_FILL_VALVES];
assign axialAccFillValve[0] to "{top}pss:fill:fill19";

/* Axial Accumulator fill valve status */
short axialAccFillValveStat[NR_AXIAL_ACC_FILL_VALVES];
assign axialAccFillValveStat[0] to "{top}ANB033:binDmdRbk1";
monitor axialAccFillValveStat[0];


/* Axial Accumulator vent valve status*/
short axialAccVentValve[NR_AXIAL_ACC_VENT_VALVES];
assign axialAccVentValve[0] to "{top}pss:fill:vent13";

/* Axial Accumulator vent valve status */
short axialAccVentValveStat[NR_AXIAL_ACC_VENT_VALVES];
assign axialAccVentValveStat[0] to "{top}PNB019:binDmdRbk1";
monitor axialAccVentValveStat[0];


/* Accumulator Isolation valve control */
short accumulatorValve[NR_ACCUMULATOR_VLAVES];
assign accumulatorValve[0] to "{top}pss:fill:accum1";	/* Axial accum. 1 */
assign accumulatorValve[1] to "{top}pss:fill:accum2";	/* Axial accum. 2 */
assign accumulatorValve[2] to "{top}pss:fill:accum3";	/* Axial accum. 3 */	
assign accumulatorValve[3] to "{top}pss:fill:accum4";	/* +X Lat accum.  */
assign accumulatorValve[4] to "{top}pss:fill:accum5";	/* -X Lat accum.  */
assign accumulatorValve[5] to "{top}pss:fill:accum6";	/* X Definer accum*/

/* Accumulator Isolation valve status */
short accumulatorValveStat[NR_ACCUMULATOR_VLAVES];
assign accumulatorValveStat[0] to "{top}ANB113:binDmdRbk1"; /* Axial accum. 1 */
assign accumulatorValveStat[1] to "{top}ANB117:binDmdRbk1"; /* Axial accum. 2 */
assign accumulatorValveStat[2] to "{top}ANB092:binDmdRbk1"; /* Axial accum. 3 */	
assign accumulatorValveStat[3] to "{top}ANB087:binDmdRbk1"; /* +X Lat accum.  */
assign accumulatorValveStat[4] to "{top}ANB116:binDmdRbk1"; /* -X Lat accum.  */
assign accumulatorValveStat[5] to "{top}ANB090:binDmdRbk1"; /* X Definer accum*/
monitor accumulatorValveStat;


/* Axial accumultor pressures */
double axialAccPressures[NR_AXIAL_ACC_PRESS_SNSRS];
assign axialAccPressures[0] to "{top}ANB113:SpareAi2";
assign axialAccPressures[1] to "{top}ANB117:SpareAi2";
assign axialAccPressures[2] to "{top}ANB092:SpareAi2";
monitor axialAccPressures;


/* Axial load  pressures */
double axialPressures[NR_AXIAL_PRESS_SNSRS];
assign axialPressures[0] to "{top}ANB090:SpareAi1";
assign axialPressures[1] to "{top}ANB091:SpareAi1";
assign axialPressures[2] to "{top}ANB092:SpareAi1";
assign axialPressures[3] to "{top}ANB113:SpareAi1";
assign axialPressures[4] to "{top}ANB114:SpareAi1";
assign axialPressures[5] to "{top}ANB115:SpareAi1";
monitor axialPressures;


/* Laterals, X-definer and Accumulaors */
double lateralPressures[NR_LAT_PRESS_SNSRS];
assign lateralPressures[0] to "{top}ANB087:SpareAi2";	/* +X Lat acc */
assign lateralPressures[1] to "{top}ANB116:SpareAi2";	/* -X Lat acc */
assign lateralPressures[2] to "{top}ANB087:SpareAi1";	/* +X Lat MC  */
assign lateralPressures[3] to "{top}ANB116:SpareAi1";	/* -X Lat MC  */
assign lateralPressures[4] to "{top}ANB088:SpareAi1";	/* +X Definer */
assign lateralPressures[5] to "{top}ANB088:SpareAi2";	/* -X Definer */

monitor lateralPressures;


/* Park system status */
string parkState;
assign parkState to "{top}park:stateNow";
monitor parkState;


/* Raise/lower program commands */
double raiseLowerCmd;
assign raiseLowerCmd to "{top}pss:raiseLower";

/* Raise/lower program state */
double raiseLowerStat;
assign raiseLowerStat to "{top}pss:raiseLowerStatus";
monitor raiseLowerStat;


/* internal variables */
short i;                   /* loop index */
short valvesOpen = TRUE;   /* Flag recording valve positions */
short pressuresOk;         /* Flag recording oil pressures */

/*********************************************************
 * State Set
 ********************************************************/

ss oilFill {
	state init {
		/* From sequencer start up only */
		when () {
			strcpy(mess, "Ready");
			pvPut(mess);
         fillCmd = STOP_FILL;
         pvPut(fillCmd);
			efClear(triggered);
		} state idle
	}
		
	state idle {
		/* From init, stoppingPump */
		when(efTest(triggered) && !strcmp(parkState,"parked"))	{
			/* Command received and M1 is parked so off we go */
			efClear(triggered);
			strcpy(mess, "Starting pump, opening valves");
			pvPut(mess);

         oilPump = PUMP_ON;
		   pvPut(oilPump);
		   
			/* Open the requisite valves */
		   for( i=0 ; i < NR_AXAIL_FILL_VALVES; i++) {
		      axialFillValve[i] = OPEN;
            pvPut(axialFillValve[i]);
		   }
		   for( i=0 ; i < NR_AXAIL_VENT_VALVES; i++) {
		      axialVentValve[i] = OPEN;
            pvPut(axialVentValve[i]);
		   }
		   for( i=0 ; i < NR_LATERAL_FILL_VALVES; i++) {
		      lateralFillValve[i] = OPEN;
            pvPut(lateralFillValve[i]);
		   }
		   for( i=0 ; i < NR_LATERAL_VENT_VALVES; i++) {
		      lateralVentValve[i] = OPEN;
            pvPut(lateralVentValve[i]);
         }
		} state openingValves
	
		when(efTest(triggered) && strcmp(parkState,"parked"))	{
			/* Command received but M1 is NOT parked. Abandon operation */
			efClear(triggered);
			strcpy(mess, "ERROR: Mirror not parked");
			pvPut(mess);
		} state idle
	}
	
	state openingValves {
		/* From idle */
		when(delay(VALVE_DELAY)) {
		   valvesOpen = TRUE;
         pressuresOk = FALSE;  /* must do this here */
		   /* check that valves are open */
		   for( i=0 ; i < NR_AXAIL_FILL_VALVES; i++) {
		      if(axialFillValveStat[i] != OPEN)
				   valvesOpen = FALSE;
		   }
			
  	      for( i=0 ; i < NR_AXAIL_VENT_VALVES; i++) {
	         if(axialVentValveStat[i] != OPEN)
			      valvesOpen = FALSE;
		   }
 
		   for( i=0 ; i < NR_LATERAL_FILL_VALVES; i++) {
	         if(lateralFillValveStat[i] != OPEN)
			      valvesOpen = FALSE;
         }

		   for( i=0 ; i < NR_LATERAL_VENT_VALVES; i++) {
	         if(lateralVentValveStat[i] != OPEN)
			      valvesOpen = FALSE;
         }
		} state movingMCs
   }
			
	
	state movingMCs {
	   /* from openingVaves */	
      when(!valvesOpen) {
      /* One or more valves didn't open so abandon operation */
      	strcpy(mess, "ERROR: One or more valves didn't open");
			pvPut(mess);
	
	   } state closingValves

      when(valvesOpen){
      /* put the master cylinders in the correct positions */
      	strcpy(mess, "Moving MCs");
			pvPut(mess);
         
         raiseLowerCmd = RAISE_LOWER_FILL;
         pvPut(raiseLowerCmd);
      } state filling
   }
   
   
   state filling {
      /* from movingMCs */

      when(delay(PRESSURISE_TIMEOUT)) {
      	strcpy(mess, "ERROR: System can't pressurise");
			pvPut(mess);
      } state closingValves

      when(raiseLowerStat == RAISE_LOWER_READY && !pressuresOk) {
         strcpy(mess, "Waiting for pressures to stablise");
         pvPut(mess);

         pressuresOk = TRUE;
         
         for( i=0 ; i < NR_AXIAL_PRESS_SNSRS; i++) {
            if(axialPressures[i] < PRESSURISED) {
               pressuresOk = FALSE;
               printf("axial %d not pressurised\n",i);
            }
         }

		   for( i=0 ; i < NR_LAT_PRESS_SNSRS; i++) {
	         if(lateralPressures[i] < PRESSURISED) {
               pressuresOk = FALSE;
               printf("lat %d not pressurised\n",i);
            }
         }
         %%epicsThreadSleep(PAUSE_DELAY); /*to stop using all CPU*/
      } state filling
      
      when(raiseLowerStat == RAISE_LOWER_READY && pressuresOk) {
         /* pressurised so move on */
      } state closingValves

      when(raiseLowerStat == RAISE_LOWER_TIMEOUT ||
           raiseLowerStat == RAISE_LOWER_OVERLOAD) {
      	strcpy(mess, "ERROR: whilst moving Master Cylinders");
			pvPut(mess);
      } state closingValves
   }
         
      
   state closingValves {
      /* From  movingMCs, filling */
      when() {
			strcpy(mess, "Closing valves");
			pvPut(mess);

		   valvesOpen = TRUE; /* must do this here */
		   
			/* Close the requisite valves */
		   for( i=0 ; i < NR_AXAIL_FILL_VALVES; i++) {
		      axialFillValve[i] = CLOSED;
            pvPut(axialFillValve[i]);
         }
		   for( i=0 ; i < NR_AXAIL_VENT_VALVES; i++) {
		      axialVentValve[i] = CLOSED;
            pvPut(axialVentValve[i]);
		   }
		   for( i=0 ; i < NR_LATERAL_FILL_VALVES; i++) {
		      lateralFillValve[i] = CLOSED;
            pvPut(lateralFillValve[i]);
		   }
		   for( i=0 ; i < NR_LATERAL_VENT_VALVES; i++) {
		      lateralVentValve[i] = CLOSED;
            pvPut(lateralVentValve[i]);
         }
		} state checkingValvesClosed
   }
   
   state checkingValvesClosed {
      /* From closingValves */
		when(delay(VALVE_DELAY)) {
		   valvesOpen = FALSE;
		   /* check that valves are closed */
		   for( i=0 ; i < NR_AXAIL_FILL_VALVES; i++) {
		      if(axialFillValveStat[i] != CLOSED)
				   valvesOpen = TRUE;
		   }
			
  	      for( i=0 ; i < NR_AXAIL_VENT_VALVES; i++) {
	         if(axialVentValveStat[i] != CLOSED)
			      valvesOpen = TRUE;
		   }
 
		   for( i=0 ; i < NR_LATERAL_FILL_VALVES; i++) {
	         if(lateralFillValveStat[i] != CLOSED)
			      valvesOpen = TRUE;
         }

		   for( i=0 ; i < NR_LATERAL_VENT_VALVES; i++) {
	         if(lateralVentValveStat[i] != CLOSED)
			      valvesOpen = TRUE;
         }
		} state stoppingPump
   }
         
    
   state stoppingPump {
      /* From checkingValvesClosed */
      when(valvesOpen) {
         fillCmd = STOP_FILL;
         pvPut(fillCmd);
			efClear(triggered);
         strcpy(mess, "ERROR: One or more valves not closed");
			pvPut(mess);
      
         oilPump = PUMP_OFF;
		   pvPut(oilPump);
      } state idle
      
      when(!valvesOpen) {
         fillCmd = STOP_FILL;
         pvPut(fillCmd);
			efClear(triggered);
         strcpy(mess, "Fill competed OK");
			pvPut(mess);
 
         oilPump = PUMP_OFF;
		   pvPut(oilPump);
      } state idle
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
		   
      
      
      
      
