program cmdReadLut

/********************************************************************
 *+
 * Module Name:
 *	cmdReadLut.stpp
 *
 * Description:
 *	PCS READ-LUT command processing state program.  This command
 *	cannot be implemented within the database because of the need 
 *	to call blocking disk I/O functions.
 *
 * See Also:
 *	cmdReadlut.sch
 *
 ********************************************************************/

/* Include Files */

%%#include <epicsStdlib.h>
%%#include <epicsStdioRedirect.h>
%%#include <epicsExport.h>
%%#include <registryFunction.h>
%%#include <iocsh.h> 
%%#include <string.h>
%%#include <math.h>
%%#include <ctype.h>

%%#include <menuCarstates.h>
%%#include "matrixLib.h"
%%#include "luts.h"


/* Declarations & Definitions */

double trigger;
assign trigger to "{top}cmd:read_lutTrig";
evflag command;
monitor trigger;
sync trigger command;

int lutId;
assign lutId to "{top}cmd:read_lutId";

string path;
assign path to "{top}cmd:read_lutPath";

short car;
assign car to "{top}read_lutC.IVAL";

string mess;
assign mess to "{top}read_lutC.IMSS";

long readStat;


/* State Sets */

ss readLut {
    state boot {
    	when () {
    	    /* Anything we need to do at startup */
    	    efClear(command);
    	} state idle
    }
    
    state idle {
    	when (efTestAndClear(command)) {
    	    %%car = menuCarstatesBUSY;
    	    pvPut(car);
    	    
    	    pvGet(lutId);
    	    pvGet(path);
    	} state busy
    }
    
    /* We do the file I/O in state busy, so seqShow is useful */
    state busy {
    	when (delay(0.1)) {
    	    %{
	    readStat = lutRead(lutId, path);
	    switch (readStat) {
		case 0:
		    car = menuCarstatesIDLE;
		    strncpy(mess, "Ok", MAX_STRING_SIZE);
		    break;
		
		case S_mat_openErr:
		    car = menuCarstatesERROR;
		    strncpy(mess, "File not found", MAX_STRING_SIZE);
		    break;
		
		case S_mat_closeErr:
		    car = menuCarstatesERROR;
		    strncpy(mess, "Problem closing file", MAX_STRING_SIZE);
		    break;
		
		case S_mat_badChar:
		    car = menuCarstatesERROR;
		    strncpy(mess, "Non-numeric data in file", MAX_STRING_SIZE);
		    break;
		
		case S_mat_colOver:
		case S_mat_colUnder:
		case S_mat_rowOver:
		case S_mat_rowUnder:
		    car = menuCarstatesERROR;
		    strncpy(mess, "Data does not fit matrix", MAX_STRING_SIZE);
		    break;
		
		default:
		    car = menuCarstatesERROR;
		    strncpy(mess, "Unknown LUT error", MAX_STRING_SIZE);
		    break;
	    }
    	    }%
    	    pvPut(mess);
    	    pvPut(car);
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

