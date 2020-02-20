program cmdInit

/********************************************************************
 *+
 * Module Name:
 *	cmdInit.stpp
 *
 * Description:
 *	PCS INIT command processing state program.  This command
 *	cannot be implemented within the database because of the need 
 *	to call blocking disk I/O functions and pvLoad.
 *
 * See Also:
 *	cmdInit.sch
 *
 *-
 *
 * $Log: cmdInit.st,v $
 * Revision 1.3  2001/09/07 22:10:01  mbec
 * checking in 3.13
 *
 * Revision 1.1  2001/09/04 20:30:47  mbec
 * *** empty log message ***
 *
 * Revision 1.2  1999/04/27 20:36:42  jmaclean
 * pv load string modified for use with later version of pvload
 *
 * Revision 1.1  1998/11/28 22:41:04  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:50  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:16  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:00  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:24  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.2  1998/03/03 15:41:06  jfm
 * INIT command now runs pvload for three files, one per subsystem -- anj
 *
 * Revision 1.1  1997/11/28 09:12:50  jfm
 * ANJs initial version
 *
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
%%#include "m1defines.h"


/* pvload isn't available in any header file.  See pvload.y */
%%extern int pvload(char *file, char *subst, int flags, int noAbort);

/* Declarations & Definitions */

double trigger;
assign trigger to "{top}cmd:initTrig";
evflag command;
monitor trigger;
sync trigger command;

short car;
assign car to "{top}initC.IVAL";

string mess;
assign mess to "{top}initC.IMSS";

string top;
int status;
string pssCmdInit;
string apssCmdInit;
string aosCmdInit;

/* State Sets */

ss init {
    state boot {
    	when () {
    	    /* Processing to do at startup */
    	    efClear(command);

	    strcpy(top, "top=");
	    strcat(top, macValueGet("top"));
	    strcat(top, ",version=.");
  	} state idle
    }
    
    state idle {
    	when (efTestAndClear(command)) {
    	    %%car = menuCarstatesBUSY;
    	    pvPut(car);
    	    
    	} state busy
    }
    
    /* We do the command processing here so seqShow is useful */
    state busy {
    	when () {
    	    /* This will probably want extending, but we're not sure what INIT
    	       is supposed to do in detail.  May add more pvloads, & LUTs. */
	    strcpy(pssCmdInit, CONF_FILES_DIR);
	    strcat(pssCmdInit, "/apssCmdInit.data");
	    strcpy(apssCmdInit, CONF_FILES_DIR);
	    strcat(apssCmdInit, "/pssCmdInit.data");
	    strcpy(aosCmdInit, CONF_FILES_DIR);
	    strcat(aosCmdInit, "/aosCmdInit.data");
	    status = pvload(pssCmdInit, top, 2, 1) ||
	    	     pvload(apssCmdInit, top, 2, 1) ||
	    	     pvload(aosCmdInit, top, 2, 1);
	    if (status) {
		%%car = menuCarstatesERROR;
		strcpy(mess, "INIT Failed");
    	    	pvPut(mess);
    	    } else {
    	    	%%car = menuCarstatesIDLE;
    	    }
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

