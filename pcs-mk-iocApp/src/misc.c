static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: misc.c,v 1.7 2002/06/26 20:36:27 gemvx Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	misc.c
 *
 * Description:
 *	Miscellaneous PCS subroutines.
 *
 *-
 *
 * $Log: misc.c,v $
 * Revision 1.7  2002/06/26 20:36:27  gemvx
 * add HydLoadCell overide
 * comprehensive logs for unparked volumes
 * and hyd/pnu overload events
 *
 * Revision 1.6  2002/06/25 21:26:12  gemvx
 * more logging for overload and volumes unparked
 *
 * Revision 1.5  2001/09/07 22:10:05  mbec
 * checking in 3.13
 *
 * Revision 1.3  2001/09/04 19:44:32  mbec
 * removing old files
 *
 * Revision 1.2  1999/12/13 21:48:06  jmaclean
 * Modified for ppc architecture. Commented out 68040 code that didn't work anyway
 *
 * Revision 1.1  1998/11/28 22:41:23  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.2  1998/09/15 23:56:01  cjm
 * Use all three inputs in carOr, add header and stop ERR masking BUSY
 *
 * Revision 1.1.1.1  1998/07/16 01:24:51  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:17  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:07  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:19  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.11  1998/04/23 15:33:00  jfm
 * Simulate command subroutine now includes 'FULL & FAST' mode - JFM
 *
 * Revision 1.10  1998/03/24 15:32:45  jfm
 * New REBOOT routine from Bret Goodrich. Doesn't work though.
 *
 * Revision 1.9  1998/03/03 16:36:41  jfm
 * Bug in eng can reset  fixed - anj
 *
 * Revision 1.8  1997/11/25 09:07:33  jfm
 * can header file included
 *
 * Revision 1.7  1997/10/17 15:29:10  jfm
 * Engineering bus reset added
 *
 * Revision 1.6  1997/05/01  11:41:36  anj
 * Gem4 upgrade, and removing extraneous records around CADs.
 * Displays use Message Buttons to set CAD string parameters.
 *
 * Revision 1.5  1997/03/03 09:36:47  jfm
 * Includes cics based debug routine
 *
 * Revision 1.4  1997/01/27  18:11:27  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 * Revision 1.3  1996/10/22 15:57:52  anj
 * Some routine header comment changes.
 *
 * Revision 1.2  1996/10/18 13:58:59  ajf
 * *** empty log message ***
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

#include <genSubRecord.h>
#include <subRecord.h>
#include <sirRecord.h>
#include <cad.h>
#include <menuCarstates.h>
#include <canBus.h>
#include "m1commands.h"
#include "debugLib.h"

/* defines for Bretts reboot code which didn't work! */
/* #if (CPU==MC68040)
#  define SYS_WDOG      ((volatile unsigned long *) 0xfff4004c)
#  define SYS_RSET      ((volatile unsigned long *) 0xfff40060)
#  define SYS_WDOG_BITS (0x00000c00)
#  define SYS_RSET_BITS (0x00250000)
#else
#error Undefined CPU type for system reset address
#endif  */
 

/********************************************************************
 *+
 * Routine name:
 *	nullSub
 *
 * Function:
 *	Does absolutely nothing
 *	when you call it.  This routine is used as the initialisation 
 *	subroutine for any subroutine or mosub records where nothing 
 *	needs to be done then.
 *
 * Invocation:
 *	status = nullSub ();
 *
 * Parameters:   
 *	None.
 *
 * Function value:
 *	status  (long)    Always returns zero.
 *
 * Defficiencies: 
 *	Actually when called from a subroutine or mosub record there 
 *	is a pointer passed into the routine, but this is not used. 
 *	In some CPU types not using the input parameters might be a 
 *	violation of the calling convention, but in the 68k family 
 *	under vxWorks we can do this.  To do this "by the book" would 
 *	need a nullMosub defined as well.
 *
 *-
 */

long nullSub(void) {
    return 0;
}


/********************************************************************
 *+
 * Routine name:
 *	simulateSub
 *
 * Function:
 *	PCS simulate command processing
 *	which converts a requested simulation mode into eight logical 
 *	values, one for each valid simulation mode, one for combined 
 *	FULL & FAST, plus their inversions. 
 *	These values can be read by any PCS subsystem which needs to set 
 *	.SIML fields on any records.
 *
 * Invocation:
 *	status = simulateSub (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct mosubRecord *)    Multi-output subroutine record
 *	(>) psub->a     (double)  Simulation mode value, 0 to 3
 *	(<) psub->vala  (double)  simVSM logical value
 *	(<) psub->valb  (double)  simNotVSM logical value
 *	(<) psub->valc  (double)  simFast logical value
 *	(<) psub->vald  (double)  simNotFast logical value
 *	(<) psub->vale  (double)  simFullOnly logical value, only FULL
 *	(<) psub->valf  (double)  simNotFullOnly logical value
 *	(<) psub->valg  (double)  simNotFull logical value, FULL OR FAST
 *	(<) psub->valh  (double)  simNotFull logical value
 *
 * Function value:
 *	status  (long)    Always returns zero.
 * 
 *-
 */
 
long simulateSub(struct genSubRecord *psub) {
    switch ((int) *(double *)psub->a) {
    	case menuSimulationVSM:
    	    *(double *)psub->vala = 1.0;
    	    *(double *)psub->valc = 0.0;
    	    *(double *)psub->vale = 0.0;
     	    *(double *)psub->valg = 0.0;
   	    break;
    	    
    	case menuSimulationFAST:
    	    *(double *)psub->vala = 0.0;
    	    *(double *)psub->valc = 1.0;
    	    *(double *)psub->vale = 0.0;
     	    *(double *)psub->valg = 1.0;
    	    break;
    	    
    	case menuSimulationFULL:
    	    *(double *)psub->vala = 0.0;
    	    *(double *)psub->valc = 0.0;
    	    *(double *)psub->vale = 1.0;
     	    *(double *)psub->valg = 1.0;
    	    break;
    	    
    	default:
    	case menuSimulationNONE:
    	    *(double *)psub->vala = 0.0;
    	    *(double *)psub->valc = 0.0;
    	    *(double *)psub->vale = 0.0;
     	    *(double *)psub->valg = 0.0;
    }
    
    /* Finally do the inverted fields */
    *(double *)psub->valb = 1.0 - *(double *)psub->vala;
    *(double *)psub->vald = 1.0 - *(double *)psub->valc;
    *(double *)psub->valf = 1.0 - *(double *)psub->vale;
    *(double *)psub->valh = 1.0 - *(double *)psub->valg;
    
    return menuCarstatesIDLE;
}

/********************************************************************
 *+
 * Routine name:
 *	simulateIni
 *
 * Function:
 *	PCS simulate command initialisation 
 *	routine which sets the initial simulation mode (none).
 *
 * Invocation:
 *	status = simulateIni (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct mosubRecord *)    Multi-output subroutine record
 *	(<) psub->vala  (double)  simVSM logical value
 *	(<) psub->valb  (double)  simNotVSM logical value
 *	(<) psub->valc  (double)  simFast logical value
 *	(<) psub->vald  (double)  simNotFast logical value
 *	(<) psub->vale  (double)  simFullOnly logical value, only FULL
 *	(<) psub->valf  (double)  simNotFullOnly logical value
 *	(<) psub->valg  (double)  simNotFull logical value, FULL OR FAST
 *	(<) psub->valh  (double)  simNotFull logical value
 *
 * Function value:
 *	status  (long)    IDLE/ERROR state for CAR record
 * 
 *-
 */
 
long simulateIni(struct genSubRecord *psub) {
    /* menuSimulationNONE */
    *(double *)psub->vala = 0.0;
    *(double *)psub->valc = 0.0;
    *(double *)psub->vale = 0.0;
    *(double *)psub->valg = 0.0;
   
    /* And set the inverted fields */
    *(double *)psub->valb = 1.0 - *(double *)psub->vala;
    *(double *)psub->vald = 1.0 - *(double *)psub->valc;
    *(double *)psub->valf = 1.0 - *(double *)psub->vale;
    *(double *)psub->valh = 1.0 - *(double *)psub->valg;
    
    return menuCarstatesIDLE;
}


long rebootSub( struct subRecord *psub )
{
    errlogPrintf("Rebooting...\n");
/*    reboot(BOOT_CLEAR);	*/	/* Clear memory during reboot */
    
/*	Brets reboot code which doesn't work!	*/
/*    printf("Rebooting in 4 seconds...\n");  	*/
/*    *(SYS_WDOG) |= SYS_WDOG_BITS;		*/
/*    *(SYS_RSET) |= SYS_RSET_BITS;		*/

    return(0);
} 

/*+
 *   Function name:
 *   carOR
 *
 *   Purpose:
 *   Combines CAR values into a single overall CAR status
 *
 *   Description:
 *   This routine combines the individual CAR status values into a single
 *   overall status. If any of the individual CAR records are BUSY then
 *   the overall state is BUSY. If none are BUSY but at least one is ERR
 *   then the overall state is ERR and if all of them are IDLE the overall
 *   state is IDLE. This method of combining them guarantees that a transition
 *   to BUSY is always obtained whenever a command is activated.
 *
 *   Invocation:
 *   status = carOR(psub)
 *
 *   Parameters: (">" input, "!" modified, "<" output)  
 *      (!)    psub     (struct subRecord *)  Pointer to subroutine record
 *
 *   Function value:
 *   (<)  status  (long)  Return status, 0 = OK
 * 
 *   Epics input parameters:
 *     a => Definition command CAR value
 *     b => Figure command CAR value
 *     c => Park command CAR value
 *
 *   Epics output parameters:
 *     val => Overall PCS CAR status
 *
 *-
 */



long carOR( struct subRecord *psub )
{
    if((psub->a == menuCarstatesIDLE) &&
       (psub->b == menuCarstatesIDLE) &&
       (psub->c == menuCarstatesIDLE))
	psub->val = menuCarstatesIDLE;

    if((psub->a == menuCarstatesERROR) ||
       (psub->b == menuCarstatesERROR) ||
       (psub->c == menuCarstatesERROR))
	psub->val = menuCarstatesERROR;

    if((psub->a == menuCarstatesBUSY) ||
       (psub->b == menuCarstatesBUSY) ||
       (psub->c == menuCarstatesBUSY))
	psub->val = menuCarstatesBUSY;

  return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	debugSub
 *
 * Function:
 *	Sets the global debug level for the PCS
 * Invocation:
 *	status = debugSub(psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    Subroutine record
 *	(>) psub->a     (double)  debug level
 *	(!) debugLevel	global debug level flag
 *
 * Function value:
 *	status  (long)    Always zero
 * 
 * External functions:
 *	debugSetDebug  (debugLib)    sets debug level.
 *
 *
 *-
 */
long debugSub(struct subRecord *psub)
{
    debugSetDebug(psub->a);
    return 0;
}

/********************************************************************
 *+
 * Routine name:
 *	debugSubIni
 *
 * Function:
 *	Initialises the global debug level for the PCS to NONE
 *
 * Invocation:
 *	status = debugSub(psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    Subroutine record
 *	(!) debugLevel	global debug level flag
 *
 * Function value:
 *	status  (long)    Always zero
 * 
 * External functions:
 *	debugSetDebug  (debugLib)    sets debug level.
 *
 *
 *-
 */
long debugSubIni(struct subRecord *psub)
{
    debugSetDebug(DNONE);
    return 0;
}

/********************************************************************
 *+
 * Routine name:
 *	engBusReset
 *
 * Function:
 *	Reset CANbus interface
 *	given by the number in A.
 *
 * Description:
 *	Calls canBusReset after looking up the relevent bus name.
 *	A=0 is allowed (does nothing), and A is cleared after each
 *	valid reset so inadvertant processing is harmless.
 *
 * Invocation:
 *	status = engbusReset (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)    Subroutine record
 *	(!) psub->a     (double)  bus number to reset, 1..8
 *	(<) psub->val   (double)  Status returned from canBusReset
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		STATUS_OK  =>  Ok
 * 
 * External functions:
 *	canBusReset  (canBus)    Resets bus with given name.
 *
 * Prior requirements:
 *	Should only be used after iocInit.
 *
 * Deficiencies:
 *	.
 *
 *-
 */

long engBusReset(struct subRecord *psub)
{
    char *busName[] = {
    	NULL, "can1", "can2", "can3", "can4", "can5", "can6", "can7", "can8"
    };
    
    if ((psub->a >= 1) &&
    	(psub->a <= 8)) {
    	psub->val = canBusReset(busName[(int) psub->a]);
    }
    
    psub->a = 0;
    
    return 0;
}
/********************************************************************
 *+
 * Routine name:
 *	refillProc
 *
 * Function:
 *	archive volumes when unparked
 *
 *-
 */
 
long refillProc(struct genSubRecord *pgsub) {
    ((double*)(pgsub->vala))[0]=*(double*)pgsub->a;
    ((double*)(pgsub->vala))[1]=*(double*)pgsub->b;
    ((double*)(pgsub->vala))[2]=*(double*)pgsub->c;
    ((double*)(pgsub->vala))[3]=*(double*)pgsub->d;
    ((double*)(pgsub->vala))[4]=*(double*)pgsub->e;
    ((double*)(pgsub->vala))[5]=*(double*)pgsub->f;
    ((double*)(pgsub->vala))[6]=*(double*)pgsub->g;
    ((double*)(pgsub->vala))[7]=*(double*)pgsub->h;
    ((double*)(pgsub->vala))[8]=*(double*)pgsub->i;
    ((double*)(pgsub->vala))[9]=*(double*)pgsub->j;
    ((double*)(pgsub->vala))[10]=*(double*)pgsub->k;
    ((double*)(pgsub->vala))[11]=*(double*)pgsub->l;
    ((double*)(pgsub->vala))[12]=*(double*)pgsub->m;
    ((double*)(pgsub->vala))[13]=*(double*)pgsub->n;
    ((double*)(pgsub->vala))[14]=*(double*)pgsub->o;
    ((double*)(pgsub->vala))[15]=*(double*)pgsub->p;
    return 0;
}

epicsRegisterFunction(engBusReset);
epicsRegisterFunction(rebootSub);
epicsRegisterFunction(simulateSub);
epicsRegisterFunction(debugSub);
epicsRegisterFunction(carOR);
epicsRegisterFunction(refillProc);
epicsRegisterFunction(nullSub);
epicsRegisterFunction(debugSubIni);
epicsRegisterFunction(simulateIni);
