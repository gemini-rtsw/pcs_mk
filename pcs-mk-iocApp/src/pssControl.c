/********************************************************************
 *+
 * Module Name:
 *	pssControl.c
 *
 * Description:
 *	Control routines for PCS passive support system
 *	including load cell processing.
 *
 *-
 *
 * $Log: pssControl.c,v $
 * Revision 1.10  2013/11/15 02:39:13  gemvx
 * Add code to center fine cylinders in the park/unpark path of the state machine.
 *
 * Revision 1.9  2005/06/09 21:49:21  gemvx
 * added some commented out LCoverload bypasses for a node box ... need to eventually add a runtime configurable bypass
 *
 * Revision 1.8  2002/07/11 02:13:46  gemvx
 * handle sect and lc overload count
 *
 * Revision 1.7  2002/06/26 20:36:27  gemvx
 * add HydLoadCell overide
 * comprehensive logs for unparked volumes
 * and hyd/pnu overload events
 *
 * Revision 1.6  2002/06/25 21:26:12  gemvx
 * more logging for overload and volumes unparked
 *
 * Revision 1.5  2001/09/07 22:10:06  mbec
 * checking in 3.13
 *
 * Revision 1.3  2001/09/04 19:44:33  mbec
 * removing old files
 *
 * Revision 1.2  1999/12/13 21:49:27  jmaclean
 * Modified for ppc architecture. Included math.h
 *
 * Revision 1.1  1998/11/28 22:41:27  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.2  1998/11/23 21:15:08  jmaclean
 * Automatic raise/lower added - jfm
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
 * Revision 1.1.1.1  1998/07/16 00:36:17  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.10  1998/06/04 09:13:57  jfm
 * Bug fix in pssPrintPositions - jfm
 *
 * Revision 1.9  1998/03/03 16:39:38  jfm
 * Bug in posnToVolume  fixed.
 * Subroutine for PSS 'in position' added - jfm
 *
 * Revision 1.8  1997/12/18 14:52:48  jfm
 * Global variables for M1 position added.
 *
 * Revision 1.7  1997/12/12 11:40:29  jfm
 * Modification for easier use of PSS by PARK command.
 * Position demand sekect added
 *
 * Revision 1.6  1997/11/28 10:59:55  jfm
 * Load cell sector allocation corrected.
 *
 * Revision 1.5  1997/11/28 09:12:19  jfm
 * Changeablr volume demand sources added.
 *
 * Revision 1.4  1997/11/20 14:36:14  jfm
 * Lateral sector loads now calculated
 * X-Definer load cells excluded from calulation now!
 *
 * Revision 1.3  1997/06/03  11:21:16  jfm
 * Tempoary Lateral load cell processing added
 *
 * Revision 1.2  1997/05/28  09:08:00  jfm
 * Modified for correct start up and open loop behaviour
 *
 * Revision 1.1  1997/03/03  09:42:15  jfm
 * First implementation of PSS
 *
 *
 ********************************************************************/

#define DEBUG 0

/** Standard include files **/
#include <epicsStdlib.h>
#include <epicsStdioRedirect.h>
#include <epicsExport.h>
#include <registryFunction.h>
#include <string.h>
#include <iocsh.h> 
#include <math.h>
#include <time.h>
#include <epicsPrint.h>

#include <string.h>
#include <math.h>

#include <dbDefs.h>
#include <dbEvent.h>
#include <dbCommon.h>
#include <recSup.h>
#include <recGbl.h>
#include <genSubRecord.h>
#include <subRecord.h>

/* Local includes */

#include "pssControl.h"
#include "m1commands.h"
#include "matrixLib.h"
#include "debugLib.h"


/* Global variables */

double  pssPosnTx;		/* Global that holds current Tx position */
double  pssPosnTy;		/* Global that holds current Ty position */
double  pssPosnTz;		/* Global that holds current Tz position */
double  pssPosnRx;		/* Global that holds current Rx position */
double  pssPosnRy;		/* Global that holds current Ry position */
double  pssPosnRz;		/* Global that holds current Rz position */

Matrix  mAxHydLoadCells;	/* Matrix holding values of the 120 axial   */
				/* 'hydraulic' load cells		    */
double  *pAxHydLoadCells;	/* Pointer to axial 'hydr' load cell matrix */

Matrix  mLatHydLoadCells;	/* Matrix holding values of the 64 lateral  */
				/* load cells (inc X-definer LCs)	    */
double  *pLatHydLoadCells;	/* Pointer to lateral load cell matrix 	    */

/* Module variables */
Matrix	mDemandedPosn; 	/* Scratch pad matrix for demanded position values */
Matrix	mPosnToVol;	/* Matrix holding conversion parameters            */
Matrix	mVolume ;	/* Scratch pad matrix for resulting volumes        */

Matrix mAxHydLcStates;	/* Vector used to specify any inoperative load cells */
			/* a matrix is used to enable loading from a remote  */
			/* file 					     */

/* define which load cells are in which sectors */
/* axial load cells and sectors                 */
const int axialHydLcTable[NR_AXIAL_SECTORS] [NR_LC_PER_SECTOR] = {
   {1, 2, 13, 14, 15, 31, 32, 33, 34, 55, 56, 57, 58, 59,	/* sector 1 */
	85, 86, 87, 88, 89, 90}, 					
   {3, 4, 16, 17, 18, 35, 36, 37, 38, 60, 61, 62, 63, 64, 	/* sector 2 */
	91, 92, 93, 94, 95, 96},					
   {5, 6, 19, 20, 21, 39, 40, 41, 42, 65, 66, 67, 68, 69, 	/* sector 3 */
	97, 98, 99, 100, 101, 102}, 				
   {7, 8, 22, 23, 24, 43, 44, 45, 46, 70, 71, 72, 73, 74,	/* sector 4 */
	103, 104, 105, 106, 107, 108},				
   {9, 10, 25, 26, 27, 47, 48, 49, 50, 75, 76, 77, 78, 79, 	/* sector 5 */
	109, 110, 111, 112, 113, 114},				
   {11, 12, 28, 29, 30, 51, 52, 53, 54, 80, 81, 82, 83, 84,	/* sector 6 */
	115, 116, 117, 118, 119, 120}			
   };
   
/* Lateral load cells and sectors                                    */
/* Lateral load cells are grouped into quadrants here purely to make */
/* calculation of diagnostic info easier.                            */
/* Numbers refer to elements of lateral load cell array              */
/* Elements 16, 24, 48, 56 are X-definers                            */
const int lateralHydLcTable[NR_LATERAL_SECTORS] [NR_LAT_LC_PER_SECTOR] = {
    {1,  2,  3,  4,  5,  6,  7,  8,  9, 10, 11, 12, 13, 14, 15},  /* +X-Y */ 
    {17, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32},  /* +X+Y */
    {33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47},  /* -X+Y */
    {49, 50, 51, 52, 53, 54, 55, 57, 58, 59, 60, 61, 62, 63, 64 }  /* -X-Y */
    };


/************************************************************************/
/*									*/
/*									*/
/*		 	Boot time initialisation			*/
/*									*/
/*									*/
/************************************************************************/

/********************************************************************
 *+
 * Routine name:
 *	pssBoot
 *
 * Function:
 *	Initialises the passive support subsystem
 *      creating matrices, allocating memory etc. It should only be called
 *	once after booting.
 *
 * Invocation:
 *	status = pssBoot (void);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *
 * Function value:
 *	status  (long)    Always returns 0
 * 
 * External functions:
 *	matCreate     (matrixLib)  Allocate memory and initialise matrix.
 *	errMessage    (iocCore)    Report errors to console & log.
 *
 * External variables:
 *	(<) mAxHydLoadCells  (Matrix)    Hydraulic load cell readings.
 *  	(<) pAxHydLoadCells  (double *)  Pointer to Hydraulic load cell readings.
 *
 * Prior requirements:
 *	None.
 *
 * Deficiencies:
 *	All pssControl matricies should be created here eventually.
 *
 *-
 */
long pssBoot(void)
{

   /* create the matricies */
   mAxHydLoadCells	= matCreate(NR_AXIAL_HYD_ACTUATORS,1);
   mLatHydLoadCells	= matCreate(NR_LATERAL_LOAD_CELLS,1);

   /* initialise pointers */
   pAxHydLoadCells  = MAT_ADDR(mAxHydLoadCells);
   pLatHydLoadCells = MAT_ADDR(mLatHydLoadCells);

   /* Check everything went Ok */
   if(pAxHydLoadCells == NULL || pLatHydLoadCells == NULL)
   {
      errlogPrintf("pssBoot: Matrix creation failed");
   }

   return (0);
}



/************************************************************************/
/*									*/
/*									*/
/*		 	Position Error Calculation 			*/
/*									*/
/*									*/
/************************************************************************/


/********************************************************************
 *+
 * Routine name:
 *	pssPosnErrInit
 *
 * Function:
 *	initialises position error mosub record
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) genSubRecord  (pgensub *)    Pointer to mosub record
 *
 * Function value:
 *	status  (long)    0 = completed ok
 * 
 *-
 */                                                                    
long pssPosnErrInit( struct genSubRecord *pgensub)
{

	*(double*) pgensub->a = 0;
	*(double*) pgensub->b = 0;
	*(double*) pgensub->c = 0;
	*(double*) pgensub->d = 0;
	*(double*) pgensub->e = 0;
	*(double*) pgensub->f = 0;

	return(0);
}


/********************************************************************
 *+
 * Routine name:
 *	pssPosnError
 *
 * Function:
 *	Calculates M1 position error
 *	by subtracting actual position from demanded position
 *
 * Description:
 *	Calculates M1 position error by subtracting actual position
 *	as measured with the position sensors from the demanded position.
 *	Demanded position is read from inputs a - f
 *	Actual position is read from inputs g - l
 *	Input m is used to open or close the pss control loop. A non -zero value
 *	will open the loop.
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) genSubRecord  (pgensub *)    Pointer to mosub record
 *
 * Function value:
 *	status  (long)    0 = completed ok
 * 
 *
 *-
 */
long pssPosnError(struct genSubRecord *pgensub) 
{ 
	long status = 0;

   if(!strcmp(pgensub->m,"Open Loop"))  
   {
   	/* open loop,so don't subtract sensor readings */
   	/* subtract last demands to generate a relative demand instead */ 
	*(double*) pgensub->vala = *(double*) pgensub->a - *(double*) pgensub->ovla;
	*(double*) pgensub->valb = *(double*) pgensub->b - *(double*) pgensub->ovlb;
	*(double*) pgensub->valc = *(double*) pgensub->c - *(double*) pgensub->ovlc;
	*(double*) pgensub->vald = *(double*) pgensub->d - *(double*) pgensub->ovld;
	*(double*) pgensub->vale = *(double*) pgensub->e - *(double*) pgensub->ovle;
	*(double*) pgensub->valf = *(double*) pgensub->f - *(double*) pgensub->ovlf;

#if DEBUG
	printf("\nOpen Loop mode");
	printf("\nm =%s.", pgensub->m );
	printf("\n inp h = %f", *(double*) pgensub->h);
	printf("\n inp b = %f", *(double*) pgensub->b);
#endif

   }
   else			/* closed loop, so subtract sensor readings */
   {	
	*(double*) pgensub->vala = *(double*) pgensub->a - *(double*) pgensub->g;
	*(double*) pgensub->valb = *(double*) pgensub->b - *(double*) pgensub->h;
	*(double*) pgensub->valc = *(double*) pgensub->c - *(double*) pgensub->i;
	*(double*) pgensub->vald = *(double*) pgensub->d - *(double*) pgensub->j;
	*(double*) pgensub->vale = *(double*) pgensub->e - *(double*) pgensub->k;
	*(double*) pgensub->valf = *(double*) pgensub->f - *(double*) pgensub->l;

#if DEBUG
	printf("\nClosed Loop mode");
#endif
   }

   return(status);
}

/********************************************************************
 *+
 * Routine name:
 *	pssSumDemandInit
 *
 * Function:
 *	initialises demand summing gensub record
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) genSubRecord  (pgsub *)    Pointer to mosub record
 *
 * Function value:
 *	status  (long)    0 = completed ok
 * 
 *-
 */                                                                    
long pssSumDemandInit( struct genSubRecord *pgsub)
{
   *(double *)pgsub->vala = 0;
   *(double *)pgsub->valb = 0;
   *(double *)pgsub->valc = 0;
   *(double *)pgsub->vald = 0;
   *(double *)pgsub->vale = 0;
   *(double *)pgsub->valf = 0;
   return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssSumDemand
 *
 * Function:
 *	Summs position demands to pss
 *	and allows sum to be cleared
 *
 * Description:
 *	Position demands in orthagonal co-ordinates are supplied on
 *	inputs a to f. Each input is added to its respective outup each time 
 *	the routine is called.
 *	Inputs i and j are used to clear the summed values by reseting outputs to zero.
 *	The outputs are cleared when input j is non-zero or when the demand
 *	source for position is not the definition command.
 *
 * Invocation:
 *	status = pssSumDemand (struct genSubRecord *pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) genSubRecord  (pgsub *)    Pointer to gensub record
 *	(>) pgsub->a      (double *)  Input A, delta Displacement along X-axis
 *	(>) pgsub->b      (double *)  Input B, delta Displacement along Y-axis
 *	(>) pgsub->c      (double *)  Input C, delta Displacement along Z-axis
 *	(>) pgsub->d      (double *)  Input D, delta Rotation about X-axis
 *	(>) pgsub->e      (double *)  Input E, delta Rotation about Y-axis
 *	(>) pgsub->f      (double *)  Input F, delta Rotation about Z-axis
 *	(>) pgsub->i      (char *)    Input i, demand source 
 *	(>) pgsub->j      (char [])   Input j, clear or normal input 
 *	(<) pgsub->vala   (double[])  Array, set of definition parameters
 *	(<) pgsub->valb   (double *)  X rotation
 *	(<) pgsub->valc   (double *)  Y rotation
 *	(<) pgsub->vald   (double *)  Z rotation
 *	(<) pgsub->vale   (double *)  X displacement
 *	(<) pgsub->valf   (double *)  Y displacement
 *	(<) pgsub->valg   (double *)  Z displacement
 *	(<) pgsub->valj   (double *)  demand source
 *
 * Function value:
 *	status  (long)    0 = completed ok
 * 
 * External functions:
 *	none.
 *
 * External variables:
 *	none.
 *
 * Prior requirements:
 *	none
 *
 * Deficiencies:
 *	.
 *
 *-
 */
long pssSumDemand( struct genSubRecord *pgsub)
{
   long   status = 0;
   double set[POSITION_SET];

   /* clear inputs? */
   if(!strcmp(pgsub->j,"Clear")||(*(char *)pgsub->i != PSS_DEFN_CMD))	
   {
      *(double *)pgsub->valb = 0;
      *(double *)pgsub->valc = 0;
      *(double *)pgsub->vald = 0;
      *(double *)pgsub->vale = 0;
      *(double *)pgsub->valf = 0;
      *(double *)pgsub->valg = 0;

      *(double *)pgsub->a = 0;
      *(double *)pgsub->b = 0;
      *(double *)pgsub->c = 0;
      *(double *)pgsub->d = 0;
      *(double *)pgsub->e = 0;
      *(double *)pgsub->f = 0;
#if DEBUG
      printf("sum demand clearing\n");
      printf("i = %d\n",*(char *)pgsub->i);
      printf("j = %s\n",(char *)pgsub->j);
#endif
   }
   else		/* sum demands, don't clear inputs */
   {
      *(double *)pgsub->valb += *(double *)pgsub->a;
      *(double *)pgsub->valc += *(double *)pgsub->b;
      *(double *)pgsub->vald += *(double *)pgsub->c;
      *(double *)pgsub->vale += *(double *)pgsub->d;
      *(double *)pgsub->valf += *(double *)pgsub->e;
      *(double *)pgsub->valg += *(double *)pgsub->f;
#if DEBUG
      printf("sum demand summing\n");
      printf("i = %d\n",*(char *)pgsub->i);
      printf("j = %s\n",(char *)pgsub->j);
#endif
   }

   /* Put individual demands in to the array and copy it to the output */   
   set[0] = *(double *)pgsub->valb;
   set[1] = *(double *)pgsub->valc;
   set[2] = *(double *)pgsub->vald;
   set[3] = *(double *)pgsub->vale;
   set[4] = *(double *)pgsub->valf;
   set[5] = *(double *)pgsub->valg;
   
   memcpy( pgsub->vala, set, POSITION_SET * sizeof(double));   

   /* Forward the demand source */
   *(char *)pgsub->valj = *(char *)pgsub->i;
    
   return(status);
}

/********************************************************************
 *+
 * Routine name:
 *	pssCalcDmdIni
 *
 * Function:
 *	Initialises All outputs to 0
 *
 * Invocation:
 *	status = pssCalcDmdIni (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		0 =>  Ok
 * 
 * Prior requirements:
 *	None
 *
 * Deficiencies:
 *	None.
 *
 *-
 */
long pssCalcDmdIni(struct genSubRecord *pgsub)  
{
   *(double *)pgsub->vala = 0;
   *(double *)pgsub->valb = 0;
   *(double *)pgsub->valc = 0;
   *(double *)pgsub->vald = 0;
   *(double *)pgsub->vale = 0;
   *(double *)pgsub->valf = 0;
   return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssCalcDmd
 *
 * Function:
 *	Selects the source of position demands to the PSS loop these are 
 *	usually from the DEFINITION command but may be from other sources
 *	e.g. a preset set of positions. The demands are absolute positions. 
 *
 * Description:
 *	A set of 6 demand positions are passed to one input as an array of 6
 *	elements.
 *	The record selects one input as a source for this array based
 *	on the value found on a 'select' input.
 *	If the source is not the DEFINITION command the baseline set of demands
 *	are set to the selected values. 
 *	Whatever the source of the demands, the output values are calculated as 
 *	the baseline value plus the value from the DEFINITION command. If the
 *	selected source is anything other than the DEFINITION command the values
 *	input on the DEFINITION command input should be zero, so the semsnds
 *	specified by the select input will efficively be output.
 *	The 6 output demands are sent on individual links.
 *
 * Invocation:
 *	status = pssCalcDmd (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *	(>) pgsub->a     (double[])  Operational demand set array
 *	(>) pgsub->b     (double[])  pre-set demand set array
 *	(>) pgsub->c     (double[])  pre-set demand set array
 *	(>) pgsub->d     (double[])  pre-set demand set array
 *	(!) pgsub->i     (double[])  internal baseline demand set array
 *	(>) pgsub->j     (char *)    demand source selection
 *	(<) pgsub->vala  (double *)  Tx demand
 *	(<) pgsub->valb  (double *)  Ty demand
 *	(<) pgsub->valc  (double *)  Tz demand
 *	(<) pgsub->vald  (double *)  Rx demand
 *	(<) pgsub->vale  (double *)  Ry demand
 *	(<) pgsub->valf  (double *)  Rz demand
 *	(<) pgsub->valj  (double *)  Normal/Zero definition demands 
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		STATUS_OK  =>  Ok
 * 
 * External functions:
 *	function1  (library name)    What this called function does.
 *
 * External variables:
 *	(>) variable  (C type)    Variable description.
 *
 * Prior requirements:
 *	Operations that must be performed before calling this function.
 *
 * Deficiencies:
 *	Any known problems with the function.
 *
 *-
 */
long pssCalcDmd(struct genSubRecord *pgsub)
{
   long 	status;
   double	*pSrc, *pBase, *pDefn;
   char		source;
   int 		i;   
   
   status = 0;
   source = *(char *)pgsub->j;
   pBase = (double *)pgsub->i;
   pDefn = (double *)pgsub->a;
      
   if( source != PSS_DEFN_CMD) /* if the source isn't the definition command */
   {                           /* we have a new base line set of demands     */
      switch ( (int)source)    /* point to the new source                    */
      {
         case (PSS_NOP):        pSrc = (double *)pgsub->b;
      			        break;
         case (PSS_PREPARK):    pSrc = (double *)pgsub->c;
   			        break;
         case (PSS_POSTPARK):   pSrc = (double *)pgsub->d;
   			        break;
         default:  	        pSrc = (double *)pgsub->b;
   			        break;
      }
      /* copy the new baseline set to the internaly held baseline array */
      for( i = 0; i < POSITION_SET; i++ )  
      {
         pBase[i] = pSrc[i];
      }
   }
   /* Set outputs from baseline plus definition demand */
   *(double *)pgsub->vala = pBase[0] + pDefn[0];
   *(double *)pgsub->valb = pBase[1] + pDefn[1];
   *(double *)pgsub->valc = pBase[2] + pDefn[2];
   *(double *)pgsub->vald = pBase[3] + pDefn[3];
   *(double *)pgsub->vale = pBase[4] + pDefn[4];
   *(double *)pgsub->valf = pBase[5] + pDefn[5];
 
   return(status);
}

/********************************************************************
 *+
 * Routine name:
 *	pssPosnSet
 *
 * Function:
 *	Copies a set of position demands to an array which is output
 *
 * Description:
 *	The 6 position demands are copied
 * 	to an array which is output. 
 *
 * Invocation:
 *	status = pssPosnSet (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *	(>) pgsub->a      (double *)  Input A, Tx demand
 *	(>) pgsub->b      (double *)  Input B, Ty demand
 *	(>) pgsub->c      (double *)  Input C, Tz demand
 *	(>) pgsub->d      (double *)  Input D, Rx demand
 *	(>) pgsub->e      (double *)  Input E, Ry demand
 *	(>) pgsub->f      (double *)  Input F, Rz demand
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		STATUS_OK  =>  Ok
 * 
 * External functions:
 *	function1  (library name)    What this called function does.
 *
 * Prior requirements:
 *	None.
 *
 * Deficiencies:
 *	Any known problems with the function.
 *
 *-
 */
long pssPosnSet(struct genSubRecord *pgsub)
{
   double set[POSITION_SET];
   
   set[0] = *(double *)pgsub->a;
   set[1] = *(double *)pgsub->b;
   set[2] = *(double *)pgsub->c;
   set[3] = *(double *)pgsub->d;
   set[4] = *(double *)pgsub->e;
   set[5] = *(double *)pgsub->f;
   
   memcpy( pgsub->vala, set, POSITION_SET * sizeof(double));   

   return(0);
}


/********************************************************************
 *+
 * Routine name:
 *	pssInPosition
 *
 * Function:
 *	Checks that the pss is in position
 *	in its 6 degrees of freedom, within given tolerances.
 *
 * Invocation:
 *	status = pssInPosition (psub, process);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)  Subroutine Record structure.
 *	(>) psub->a   (double)	Tx position error
 *	(>) psub->b   (double)  Ty position error
 *	(>) psub->c   (double)  Tz position error
 *	(>) psub->d   (double)  Rx position error
 *	(>) psub->e   (double)  Ry position error
 *	(>) psub->f   (double)  Rz position error
 *	(>) psub->g   (double)  Tx tolerance
 *	(>) psub->h   (double)  Ty tolerance
 *	(>) psub->i   (double)  Tz tolerance
 *	(>) psub->j   (double)  Rx tolerance
 *	(>) psub->k   (double)  Ry tolerance
 *	(<) psub->l   (double)  Rz tolerance
 *	(<) psub->val (double)  In position flag. True = in position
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

long pssInPosition(struct subRecord *psub, long (*process)()) 
{
   static char f = 0;
   char ft = ((fabs(psub->a) <= psub->g) && (fabs(psub->b) <= psub->h) && (fabs(psub->c) <= psub->i) && (fabs(psub->d) <= psub->j) && (fabs(psub->e) <= psub->k) && (fabs(psub->f) <= psub->l));

   psub->val = (ft && f);
   
   f = ft;

   return 0;
}

/************************************************************************/
/*									*/
/*									*/
/*		 Position Demand To volume conversion 			*/
/*									*/
/*									*/
/************************************************************************/

/********************************************************************
 *+
 * Routine name:
 *	pssPosnToVolInit
 *
 * Function:
 *	Initialises all the routines required for position to volume conversion
 *	processing
 *	Creates the 3 matricies required for position to volume conversion.
 *	Does not read any files or initialise matricies. This routine is the 
 *	initialisation subroutine for the record M1:pss:posnToVol -- it 
 *	should only be called once after booting or allocated memory will 
 *	be lost.
 *
 *
 * Description:
 *	Allocates memory for the matricies describing 
 *		demanded coordinate position 
 *		position to volume conversion
 *		demanded hydraulic fluid volume
 *	Prints error message if insufficient memory available
 *	
 * Invocation:
 *	status = pssPosnToVolInit (pgsub);
 *
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgsub  (struct genSubRecord *)  general subroutine structure.
 *
 * Function value:
 *	status  (long)    status (always 0)
 *
 * External functions:
 *	matCreate  (matrixLib)    Creates new matrix of given size
 *
 * Deficiencies:
 *	May add mutex protection for matrix data
 *	Improved error reporting required
 *
 *-
 */
long pssPosnToVolInit(struct genSubRecord *pgsub)
{
	/* create matricies */
	mDemandedPosn 	= matCreate(PSS_NUM_DMD_POSNS, 1);
	mPosnToVol	= matCreate(PSS_PTV_ROWS, PSS_PTV_COLS);
	mVolume 	= matCreate(PSS_NUM_VOLUMES, 1);

	if(   	   (mDemandedPosn 	== NULL) 
	   	|| (mPosnToVol 		== NULL) 
	   	|| (mVolume 		== NULL))
	{
		errlogPrintf("Insufficient memory to create PtV matricies");
        	recGblSetSevr(pgsub, PSS_STAT_INITERR, PSS_SEVR_INITERR);
	}
	return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssLoadPosnToVolMatrix
 *
 * Function:
 *	load 'demanded position to demanded volume' conversion matrix
 *
 * Description:
 *	load 'demanded position to demanded volume' conversion matrix
 *	not static because this routine can be used following a command from
 *	the TCS. takes name of file to be loaded into matrix.
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) filename  (char *)    pointer to filename
 *
 * Function value:
 *	status  (long)    Return status (see matrixLib), one of:
 *		S_mat_OK        =>  0 = Ok
 *		S_mat_openErr   =>  File not found
 *		S_mat_closeErr  =>  Problem closing file
 *		S_mat_badChar   =>  Numeric conversion failed
 *		S_mat_colOver   =>  Too many values on line
 *		S_mat_colUnder  =>  Too few values on line
 *		S_mat_rowOver   =>  Too many lines of data
 *		S_mat_rowUnder  =>  Too few lines of data
 * 
 * External functions:
 *	matRead  (matrixLib)    Reads values for matrix from file.
 *
 * Prior requirements:
 *	Matrix must have been created using matCreate.  File must exist,
 *	be readable and have the correct format.
 *
 *
 *-
 */
long pssLoadPosnToVolMatrix(char *filename)
{
	return(matRead(mPosnToVol, filename));
}

/********************************************************************
 *+
 * Routine name:
 *	pssPosnToVol
 *
 * Function:
 *	Caculates change in hyraulic fluid volume to reach demanded position
 *	change
 *
 * Description:
 *	Takes 6 co-ordinate positions  inputs a - f
 *	Multiplies them, as a vector, by the conversion matrix to produce
 *	nine hydraulic fuid volume changes on outputs vala - vali
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgsub  (struct genSubRecord)    Pointer to genSub record structure
 *
 * Function value:
 *	status  (long)    record status
 *		0  =>  Ok
 * 		non-zero => error
 *
 * External functions:
 *	matMultiply  (matLib)    Multiplies two matricies.
 *
 * Prior requirements:
 *	All three matrices must be generated with matCreate.  The 
 *	matrix sizes must be conformal for the multiplication.
 *
 * Deficiencies:
 *	Add alarm signaling of errors
 *
 *-
 */
long pssPosnToVol( struct genSubRecord *pgsub)
{
	long status = 0 ;

 	/* read in demanded positions to demand matrix */
	MAT_CELL(mDemandedPosn, 0, 0) = *((double *)pgsub->a);
	MAT_CELL(mDemandedPosn, 1, 0) = *((double *)pgsub->b);
	MAT_CELL(mDemandedPosn, 2, 0) = *((double *)pgsub->c);
	MAT_CELL(mDemandedPosn, 3, 0) = *((double *)pgsub->d);
	MAT_CELL(mDemandedPosn, 4, 0) = *((double *)pgsub->e);
	MAT_CELL(mDemandedPosn, 5, 0) = *((double *)pgsub->f);

	matMultiply(mPosnToVol, mDemandedPosn, mVolume);


	/* output volume demands */

	/* X-Definers */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 0, 0)) > *(double *)pgsub->g )
	{
   	   *(double *)pgsub->vala = MAT_CELL(mVolume, 0, 0) ;
	}
	else
	{
	   *(double *)pgsub->vala = 0;
	}


	/* Lateral 1 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 1, 0)) > *(double *)pgsub->h )
	{
  	   *(double *)pgsub->valb = MAT_CELL(mVolume, 1, 0) ;
	}
	else
	{
	   *(double *)pgsub->valb = 0;
	}

	/* Lateral 2 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 2, 0)) > *(double *)pgsub->h )
	{
   	   *(double *)pgsub->valc = MAT_CELL(mVolume, 2, 0) ;
	}
	else
	{
	   *(double *)pgsub->valc = 0;
	}

	/* Axial 1 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 3, 0)) > *(double *)pgsub->i )
	{
   	   *(double *)pgsub->vald = MAT_CELL(mVolume, 3, 0) ;
	}
	else
	{
	   *(double *)pgsub->vald = 0;
	}

	/* Axial 2 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 4, 0)) > *(double *)pgsub->i )
	{
   	   *(double *)pgsub->vale = MAT_CELL(mVolume, 4, 0) ;
	}
	else
	{
	   *(double *)pgsub->vale = 0;
	}

	/* Axial 3 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 5, 0)) > *(double *)pgsub->i )
	{
   	   *(double *)pgsub->valf = MAT_CELL(mVolume, 5, 0) ;
	}
	else
	{
	   *(double *)pgsub->valf = 0;
	}

	/* Axial 4 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 6, 0)) > *(double *)pgsub->i )
	{
   	   *(double *)pgsub->valg = MAT_CELL(mVolume, 6, 0) ;
	}
	else
	{
	   *(double *)pgsub->valg = 0;
	}

	/* Axial 5 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 7, 0)) > *(double *)pgsub->i )
	{
   	   *(double *)pgsub->valh = MAT_CELL(mVolume, 7, 0) ;
	}
	else
	{
	   *(double *)pgsub->valh = 0;
	}

	/* Axial 6 */
	/* Check for dead band */
	if( fabs(MAT_CELL(mVolume, 8, 0)) > *(double *)pgsub->i )
	{ 
   	   *(double *)pgsub->vali = MAT_CELL(mVolume, 8, 0) ;
	}
	else
	{
	   *(double *)pgsub->vali = 0;
	}

 	return(status);   
}

/********************************************************************
 *+
 * Routine name:
 *	pssPosnToVolPrintMat
 *
 * Function:
 *	prints position to volume matricies for diagnostic purposes
 *
 * Function value:
 *	status  (long)    Return status (always 0)
 *
 * External functions:
 *	matPrint  (matLib)    Prints contents of given matrix
 *	printf    (stdio)     Text output
 *
 * Prior requirements:
 *	Matrix must have been created with pssInitPosnToVolProcessing
 *
 *-
 */
int pssPosnToVolPrintMat(void)
{

	printf("\nDemanded Position Matrix\n");
  	matPrint(mDemandedPosn);

	printf("\nConversion Matrix\n");
  	matPrint(mPosnToVol);

	printf("\nVolume Matrix\n");
  	matPrint(mVolume);
  
   return(0);

}

/************************************************************************/
/*									*/
/*									*/
/*		 	Hydraulic Load cell processing 			*/
/*									*/
/*									*/
/************************************************************************/

/********************************************************************
 *+
 * Routine name:
 *	pssAxHydLoad
 *
 * Function:
 *	Calculates load per sector and total load on axial supports
 *	from the axial hydraulic load cells. The load for each sector is 
 *	calculated and output. The total load is obtained by summing
 *	the sector loads and is output on a separate link. 
 *
 * Invocation:
 *	status = pssAxHydLoad (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		0 =>  Ok
 * 
 * External functions:
 *	MAT_CELL  (matrixLib)    a macro that returns the value of 1 matrix cell.
 *
 * External variables:
 *	(>) mAxHydLoadCells  (Matrix)    Vector of the 120 load cell values.
 *
 * Prior requirements:
 *	mAxHydLoadCells must be initilaised by calling pssBoot.
 *
 * Deficiencies:
 *	mAxHydLcStates should be used to exclude load cells that are known to 
 *	be faulty.
 *
 *-
 */
long pssAxHydLoad(struct genSubRecord *pgsub)
{

   double axialSectorLoad[NR_AXIAL_SECTORS];	/* array of sector loads */
   double sum = 0;				/* stores sum during count */
   double lcWarningLevel;                       /* warning and alarm limits */
   double lcAlarmLevel;
   double sectorWarningLevel;
   double sectorAlarmLevel;
   int lcAlarmStatus;			        /* alarm flags */
   int sectorAlarmStatus;
   int i, j;					/* loop counters */
   double thisLc;				/* scratch variable */

   int sectorOverloadCount;
   int lcOverloadCount;
   
   sectorOverloadCount=0;
   lcOverloadCount=0;
   
   lcAlarmStatus = 0;			
   sectorAlarmStatus = 0;

   sectorWarningLevel = *(double *)pgsub->a;	/* get current limits */
   sectorAlarmLevel   = *(double *)pgsub->b;
   lcWarningLevel     = *(double *)pgsub->c;
   lcAlarmLevel       = *(double *)pgsub->d;

   debugLogMessage(DEBUG_FULL, "Doing axial load calc");
   for( i=0 ; i < NR_AXIAL_SECTORS ; i++)	/* for each sector */
   {
      axialSectorLoad[i] = 0;
      for( j=0 ; j < NR_LC_PER_SECTOR ; j++)	/* sum the load for the sector */
      {
         thisLc = MAT_CELL(mAxHydLoadCells, axialHydLcTable[i][j], 0);
         debugLogLong(DEBUG_FULL, "Adding Axial load cell", 
                      (long)axialHydLcTable[i][j]);
         axialSectorLoad[i] += thisLc;
         if(thisLc > lcAlarmLevel) {
	   /* temporary LCoverload bypass for ANB119 */
	   /*if (i == 5 && j == 18) {
	      printf("\n\nBypassing an Alarm LCoverloadEvent in ANB119\n\n"); 
	      continue; 
	      }*/
            lcAlarmStatus |= ALARM_FLAG;
            lcOverloadCount++;
            }
         else {
            if(thisLc > lcWarningLevel) {
	      /* temporary LCoverload bypass for ANB119 */
	      /*if (i == 5 && j == 18) {
		printf("\n\nBypassing a Warning LCoverloadEvent in ANB119\n\n"); 
		continue; 
		}*/
               lcAlarmStatus |= WARNING_FLAG;
               lcOverloadCount++;
               }
            }
         
         ((double*)(pgsub->valj))[8+axialHydLcTable[i][j]]= thisLc;
         }
   }

   *(double *)pgsub->vala = axialSectorLoad[0];		
   *(double *)pgsub->valb = axialSectorLoad[1];
   *(double *)pgsub->valc = axialSectorLoad[2];
   *(double *)pgsub->vald = axialSectorLoad[3];
   *(double *)pgsub->vale = axialSectorLoad[4];
   *(double *)pgsub->valf = axialSectorLoad[5];

   for( i=0 ; i < NR_AXIAL_SECTORS ; i++ )
   {
      sum += axialSectorLoad[i];

      if(axialSectorLoad[i] > sectorAlarmLevel) {
         sectorAlarmStatus |= ALARM_FLAG;
         sectorOverloadCount++;
         }
      else {
         if(axialSectorLoad[i] > sectorWarningLevel) {
            sectorAlarmStatus |= WARNING_FLAG;
            sectorOverloadCount++;
            }
         }
   }

   *(double *)pgsub->valg = sum;

   ((double*)(pgsub->valj))[0]= sectorOverloadCount;	
   ((double*)(pgsub->valj))[1]= lcOverloadCount;	
   ((double*)(pgsub->valj))[2]= sum;	
   ((double*)(pgsub->valj))[3]= axialSectorLoad[0];	
   ((double*)(pgsub->valj))[4]= axialSectorLoad[1];	
   ((double*)(pgsub->valj))[5]= axialSectorLoad[2];	
   ((double*)(pgsub->valj))[6]= axialSectorLoad[3];	
   ((double*)(pgsub->valj))[7]= axialSectorLoad[4];	
   ((double*)(pgsub->valj))[8]= axialSectorLoad[5];	


   if(lcAlarmStatus & ALARM_FLAG)
      *(double *)pgsub->vali = ALARM_FLAG;
   else
      if(lcAlarmStatus & WARNING_FLAG)
         *(double *)pgsub->vali = WARNING_FLAG;
      else
         *(double *)pgsub->vali = 0;

   if(sectorAlarmStatus & ALARM_FLAG)
      *(double *)pgsub->valh = ALARM_FLAG;
   else
      if(sectorAlarmStatus & WARNING_FLAG)
         *(double *)pgsub->valh = WARNING_FLAG;
      else
         *(double *)pgsub->valh = 0;
   
   /* achive on event only */
   
   if (sectorAlarmStatus || lcAlarmStatus)
      *(long *)pgsub->valk=0;
   else
      *(long *)pgsub->valk=1;



       
   return(0);
}


/********************************************************************
 *+
 * Routine name:
 *	pssLatHydLoad
 *
 * Function:
 *	Calculates total load on lateral supports
 *	from the lateral load cells. Also calculates load on load
 *	cells in a particular half of the cell, i.e. +X, -X, +Y, -Y
 *      and load in -X and -Y directions 
 *
 * Invocation:
 *	status = pssLatHydLoad (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		0 =>  Ok
 * 
 * External functions:
 *	MAT_CELL  (matrixLib)    a macro that returns the value of 1 matrix cell.
 *
 * External variables:
 *	(>) mLatHydLoadCells  (Matrix)    Vector of the 64 load cell values.
 *
 * Prior requirements:
 *	mLatHydLoadCells must be initilaised by calling pssBoot.
 *
 * Deficiencies:
 *	mLAtHydLcStates should be used to exclude load cells that are known to 
 *	be faulty.
 *
 *-
 */
long pssLatHydLoad(struct genSubRecord *pgsub)
{

   double lateralSectorLoad[NR_LATERAL_SECTORS];/* array of sector loads */
   double sum = 0;				/* stores sum during count */
   int i, j;					/* loop counters */

   debugLogMessage(DEBUG_FULL, "Doing lateral load calc");
   for( i=0 ; i < NR_LATERAL_SECTORS ; i++)	/* for each sector */
   {
      lateralSectorLoad[i] = 0;
      for( j=0 ; j < NR_LAT_LC_PER_SECTOR ; j++) /* sum the load for the sector */
      {
         debugLogLong(DEBUG_FULL, "Adding Lateral load cell", 
                      (long)lateralHydLcTable[i][j]);
         lateralSectorLoad[i] += MAT_CELL(mLatHydLoadCells, 
                                          lateralHydLcTable[i][j], 0);
      }
   }

   /* Calculate loads by axies */
   /* Load on +X load cells = +X+Y quadrant + +X-Y quadrant */
   *(double *)pgsub->vala = lateralSectorLoad[PX_PY] + 
                            lateralSectorLoad[PX_MY];
   /* Load on -X load cells = -X+Y quadrant + -X-Y quadrant */
   *(double *)pgsub->valb = lateralSectorLoad[MX_PY] + 
                            lateralSectorLoad[MX_MY];
   /* Load on +Y load cells = +X+Y quadrant + -X+Y quadrant */
   *(double *)pgsub->valc = lateralSectorLoad[PX_PY] + 
                            lateralSectorLoad[MX_PY];
   /* Load on -Y load cells = +X-Y quadrant + -X-Y quadrant */
   *(double *)pgsub->vald = lateralSectorLoad[PX_MY] + 
                            lateralSectorLoad[MX_MY];
                            
    /* Total load on -X = -X+Y quadrant + -X-Y quadrant      */
   /*                   - +X+Y quadrant - +X-Y quadrant     */
   *(double *)pgsub->vale = lateralSectorLoad[MX_PY] + 
                            lateralSectorLoad[MX_MY] -
                            lateralSectorLoad[PX_PY] - 
                            lateralSectorLoad[PX_MY] ;
 
  /* Total load on -Y = +X-Y quadrant + -X-Y quadrant      */
   /*                   - +X+Y quadrant - -X+Y quadrant     */
   *(double *)pgsub->valf = lateralSectorLoad[PX_MY] + 
                            lateralSectorLoad[MX_MY] -
                            lateralSectorLoad[PX_PY] - 
                            lateralSectorLoad[MX_PY] ;

   for( i=0 ; i < NR_LATERAL_SECTORS ; i++ )
   {
      sum += lateralSectorLoad[i];
   }

   /* Calculate total load on lateral load cells */
   *(double *)pgsub->valg = sum;

   return(0);
}

/************************************************************************/
/*									*/
/*									*/
/*		 	Selecting volume demand sources 			*/
/*									*/
/*									*/
/************************************************************************/


/********************************************************************
 *+
 * Routine name:
 *	pssVolSelIni
 *
 * Function:
 *	Initialises All outputs to 0
 *
 * Invocation:
 *	status = pssVolSelIni (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		0 =>  Ok
 * 
 * Prior requirements:
 *	None
 *
 * Deficiencies:
 *	None.
 *
 *-
 */
long pssVolSelIni(struct genSubRecord *pgsub)  
{
   *(double *)pgsub->vala = 0;
   *(double *)pgsub->valb = 0;
   *(double *)pgsub->valc = 0;
   *(double *)pgsub->vald = 0;
   *(double *)pgsub->vale = 0;
   *(double *)pgsub->valf = 0;
   *(double *)pgsub->valg = 0;
   *(double *)pgsub->valh = 0;
   *(double *)pgsub->vali = 0;
   *(double *)pgsub->valj = 0;
   return(0);
}


/********************************************************************
 *+
 * Routine name:
 *	pssVolSel
 *
 * Function:
 *	Selects the source of volume demands to the master cylinders
 *	these are usually from the PSS but may be from other sources
 *	e.g. a preset set of volumes to get to a particular position. The
 *	demands may be absolute or deltas. 
 *
 * Description:
 *	A set of 9 demand volumes plus and absolute/delta flag are
 *	passed to one input as an array of 10 elements.
 *	The record selects one input as a source for this array based
 *	on the value found on a 'select' input.
 *	If the source is the PSS the volume demands from input 'A' will
 *	always be coppied to the output. If the source is anything other 
 *	than normal PSS operation then the selected set of demands are only
 *	copied to the output when an 'APPLY' is done by setting input j to
 *	TRUE. This can be done by a dm message button or a sequence program.
 *      After the new set is applied once, a delta demand of 0 is sent, i.e. 
 *	the volumes will not change until an 'APPLY' is done again or the 
 *	source is set to PSS.
 *
 * Invocation:
 *	status = pssVolSel (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *	(>) pgsub->a     (double[])  Operational demand set array
 *	(>) pgsub->b     (double[])  pre-set demand set array
 *	(>) pgsub->c     (double[])  pre-set demand set array
 *	(>) pgsub->d     (double[])  pre-set demand set array
 *	(>) pgsub->e     (double[])  pre-set demand set array
 *	(>) pgsub->i     (char *)    demand source selection
 *	(>!) pgsub->j    (char *)    APPLY flag
 *	(<) pgsub->vala  (double *)  X-Definer demand
 *	(<) pgsub->valb  (double *)  Lateral sector 1 (+X) demand
 *	(<) pgsub->valc  (double *)  Lateral sector 2 (-X) demand
 *	(<) pgsub->vald  (double *)  Axial sector 1 demand
 *	(<) pgsub->vale  (double *)  Axial sector 2 demand
 *	(<) pgsub->valf  (double *)  Axial sector 3 demand
 *	(<) pgsub->valg  (double *)  Axial sector 4 demand 
 *	(<) pgsub->valh  (double *)  Axial sector 5 demand 
 *	(<) pgsub->vali  (double *)  Axial sector 6 demand 
 *	(<) pgsub->valj  (double *)  Absolute/delta demand 
 *
 * Function value:
 *	status  (C type)    Description, one of the values:
 *		STATUS_OK  =>  Ok
 * 
 * External functions:
 *	function1  (library name)    What this called function does.
 *
 * External variables:
 *	(>) variable  (C type)    Variable description.
 *
 * Prior requirements:
 *	Operations that must be performed before calling this function.
 *
 * Deficiencies:
 *	Any known problems with the function.
 *
 *-
 */
long pssVolSel(struct genSubRecord *pgsub)
{
   long 	status;
   double	*ptr;
   double	source;
   double	apply;
   
   status = 0;
   source = *(double *)pgsub->i;
   apply = *(double *)pgsub->h;
      
   if( apply == 1 || source == PSS_POSITION)
   {
       switch ( (int)source)
      {
         case (PSS_POSITION):   ptr = (double *)pgsub->a;
      			        break;
         case (PSS_LOWER):      ptr = (double *)pgsub->b;
   			        break;
         case (PSS_RAISE):      ptr = (double *)pgsub->c;
   			        break;
         case (PSS_OUT):	ptr = (double *)pgsub->d;
   			        break;
         case (PSS_IN):	        ptr = (double *)pgsub->e;
   			        break;
         default:  	        ptr = (double *)pgsub->a;
   			        break;
      }
      /* Set outputs from input array */
      *(double *)pgsub->vala = ptr[0];
      *(double *)pgsub->valb = ptr[1];
      *(double *)pgsub->valc = ptr[2];
      *(double *)pgsub->vald = ptr[3];
      *(double *)pgsub->vale = ptr[4];
      *(double *)pgsub->valf = ptr[5];
      *(double *)pgsub->valg = ptr[6];
      *(double *)pgsub->valh = ptr[7];
      *(double *)pgsub->vali = ptr[8];
      *(double *)pgsub->valj = ptr[9];
   }
   else   /* dont send a demand change */
   {
      /* Set outputs from input array */
      *(double *)pgsub->vala = 0;
      *(double *)pgsub->valb = 0;
      *(double *)pgsub->valc = 0;
      *(double *)pgsub->vald = 0;
      *(double *)pgsub->vale = 0;
      *(double *)pgsub->valf = 0;
      *(double *)pgsub->valg = 0;
      *(double *)pgsub->valh = 0;
      *(double *)pgsub->vali = 0;
      *(double *)pgsub->valj = 0; /* these are delta demands */
   }
   *(double *)pgsub->h = 0;      /* reset 'APPLY' field so that we only  */
   				 /* send 1 set */
   
   return(status);
}


/********************************************************************
 *+
 * Routine name:
 *	pssVolumeSet
 *
 * Function:
 *	Copies a set of volume demands to an array which is output
 *
 * Description:
 *	The 9 volume demands plus an absolute/delta flag are copied
 * 	to an array which is output. 
 *
 * Invocation:
 *	status = pssVolumeSet (pgsub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *	(>) pgsub->a      (double *)  Input A, X-Definer demand
 *	(>) pgsub->b      (double *)  Input B, Lateral sector 1 (+X) demand
 *	(>) pgsub->c      (double *)  Input C, Lateral sector 2 (-X) demand
 *	(>) pgsub->d      (double *)  Input D, Axial sector 1 demand
 *	(>) pgsub->e      (double *)  Input E, Axial sector 2 demand
 *	(>) pgsub->f      (double *)  Input F, Axial sector 3 demand
 *	(>) pgsub->g      (double *)  Input G, Axial sector 4 demand 
 *	(>) pgsub->h      (double *)  Input H, Axial sector 5 demand 
 *	(>) pgsub->i      (double *)  Input I, Axial sector 6 demand 
 *	(>) pgsub->j      (double *)  Input J, Absolute/delta demand 
 *	(<) pgsub->vala   (double[])  demand set array

 * Function value:
 *	status  (C type)    Description, one of the values:
 *		STATUS_OK  =>  Ok
 * 
 * External functions:
 *	function1  (library name)    What this called function does.
 *
 * Prior requirements:
 *	None.
 *
 * Deficiencies:
 *	Any known problems with the function.
 *
 *-
 */
long pssVolumeSet(struct genSubRecord *pgsub)
{
   double set[VOLUME_SET];
   
   set[0] = *(double *)pgsub->a;
   set[1] = *(double *)pgsub->b;
   set[2] = *(double *)pgsub->c;
   set[3] = *(double *)pgsub->d;
   set[4] = *(double *)pgsub->e;
   set[5] = *(double *)pgsub->f;
   set[6] = *(double *)pgsub->g;
   set[7] = *(double *)pgsub->h;
   set[8] = *(double *)pgsub->i;
   set[9] = *(double *)pgsub->j;	/* abs/delta flag */
   
   memcpy( pgsub->vala, set, VOLUME_SET * sizeof(double));   

   return(0);
}

/************************************************************************/
/*									*/
/*									*/
/*		 	Diagnostic routines	 			*/
/*									*/
/*									*/
/************************************************************************/


/********************************************************************
 *+
 * Routine name:
 *	pssPrintPosns
 *
 * Function:
 *	Prints contents of position global variables
 *
 * Invocation:
 *	pssPrintPosns ();
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) parameter  (C type)    Parameter description
 *
 * Function value:
 *	void
 * 
 * Prior requirements:
 *	None
 *
 * Deficiencies:
 *	None.
 *
 *-
 */
void pssPrintPosns(void)
{
   printf("\nTx = %f", pssPosnTx);
   printf("\nTy = %f", pssPosnTy);
   printf("\nTz = %f", pssPosnTz);
   printf("\nRx = %f", pssPosnRx);
   printf("\nRy = %f", pssPosnRy);
   printf("\nRz = %f\n", pssPosnRz);
}   
epicsRegisterFunction(pssVolumeSet);
epicsRegisterFunction(pssLatHydLoad);
epicsRegisterFunction(pssVolSelIni);
epicsRegisterFunction(pssVolSel);
epicsRegisterFunction(pssPosnSet);
epicsRegisterFunction(pssInPosition);
epicsRegisterFunction(pssPosnToVolInit);
epicsRegisterFunction(pssPosnToVol);
epicsRegisterFunction(pssCalcDmd);
epicsRegisterFunction(pssCalcDmdIni);
epicsRegisterFunction(pssAxHydLoad);
epicsRegisterFunction(pssSumDemand);
epicsRegisterFunction(pssSumDemandInit);
epicsRegisterFunction(pssPosnErrInit);
epicsRegisterFunction(pssPosnError);
epicsExportAddress(double, pssPosnTx);
epicsExportAddress(double, pssPosnTy);
epicsExportAddress(double, pssPosnTz);
epicsExportAddress(double, pssPosnRx);
epicsExportAddress(double, pssPosnRy);
epicsExportAddress(double, pssPosnRz);

static const iocshFuncDef pssBootFuncDef =
         {"pssBoot", 0, NULL};

static void pssBootCallFunc(const iocshArgBuf *args)
{
   pssBoot();
}

static void gemRegisterPssBootCommands(void)
{
      iocshRegister(&pssBootFuncDef, pssBootCallFunc);
}
epicsExportRegistrar(gemRegisterPssBootCommands);


static const iocshArg pssLoadPTVMatArg0 = {"file", iocshArgString };

static const iocshArg *pssLoadPTVMatArgs[] = { &pssLoadPTVMatArg0 };

static const iocshFuncDef pssLoadPTVMatFuncDef =
         {"pssLoadPosnToVolMatrix", 1, pssLoadPTVMatArgs};

static void pssLoadPTVMatCallFunc(const iocshArgBuf *args)
{
   pssLoadPosnToVolMatrix(args[0].sval);
}

static void pssRegisterLoadPTVMatCommands(void)
{
      iocshRegister(&pssLoadPTVMatFuncDef, pssLoadPTVMatCallFunc);
}
epicsExportRegistrar(pssRegisterLoadPTVMatCommands);
