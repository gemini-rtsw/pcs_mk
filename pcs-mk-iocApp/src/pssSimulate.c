/********************************************************************
 *+
 * Module Name:
 *	pssSimulate.c
 *
 * Description:
 *	Contains routines for simulating behavior of M1 under control of the 
 *	pss. 
 *
 *-
 *
 * $Log: pssSimulate.c,v $
 * Revision 1.3  2001/09/07 22:10:08  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:32  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:52  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:18  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:10  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:20  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.2  1998/02/11 14:12:49  jfm
 * Simulation of position sensor 3 changed because of different polarity on system as built Vs that assumed in IGPO algorithm.
 *
 * Revision 1.1  1997/03/03  09:42:26  jfm
 * First implementation of PSS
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

#include <dbDefs.h>
#include <dbCommon.h>
#include <recSup.h>
#include <recGbl.h>
#include <genSubRecord.h>


/* Local includes */

#include "matrixLib.h"
#include "pssSensors.h"
#include "pssControl.h"
#include "pssSimulate.h"

/* Module variables */
Matrix	mVolToPosn; 	/* Matrix for converting volume displacement to */
			/* position  */
Matrix	mPosnToSens; 	/* Matrix for converting co-ordinate displacement to */
			/* sensor displacement  */
Matrix  mSimVolume;	/* Volumes input */
Matrix	mSimPosn;	/* Position, in co-ordinate values */
Matrix	mSimSensors;	/* Simulated sensor values to output */

/********************************************************************
 *+
 * Routine name:
 *	pssInitSim
 *
 * Function:
 *	Initialises all the routines required for simulating M1
 *	Creates the 5 matricies required for M1 simulation.
 *	Does not read any files or initialise matricies. This routine is the 
 *	initialisation subroutine for the record M1:pss:simM1 -- it 
 *	should only be called once after booting or allocated memory will 
 *	be lost.
 *
 *
 * Description:
 *	Allocates memory for the matricies describing 
 *		simulated hydraulic fluid volume
 *		volume to position conversion
 *		simulated coordinate position 
 *		position to sensor readings conversion
 *		simulated sensor readings
 *	Prints error message if insufficient memory available
 *	
 * Invocation:
 *	status = pssInitSim (pgsub);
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
long pssInitSim(struct genSubRecord *pgsub)
{
	/* create matricies */
	mVolToPosn 	= matCreate(PSS_VTP_ROWS, PSS_VTP_COLS);
	mPosnToSens	= matCreate(PSS_PTS_ROWS, PSS_PTS_COLS);
	mSimVolume 	= matCreate(6, 1);
	mSimPosn 	= matCreate(PSS_NUM_DMD_POSNS, 1);
	mSimSensors 	= matCreate(PSS_NUM_SENSORS, 1);

	if(   	   (mVolToPosn 		== NULL) 
	   	|| (mPosnToSens 	== NULL) 
	   	|| (mSimVolume 		== NULL) 
	   	|| (mSimPosn 		== NULL) 
	   	|| (mSimSensors 	== NULL))
	{
		errlogPrintf( "Insufficient memory to create PtV matricies");
        	recGblSetSevr(pgsub, PSS_STAT_INITERR, PSS_SEVR_INITERR);
	}
	return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssLoadSimMatricies
 *
 * Function:
 *	Loads conversion matricies required for pss simulation
 *
 * Description:
 *	load 'fluid volume to simulated position' conversion matrix
 *	and 'simulated position to simulated sensor values' conversion
 *	matrix.
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) VtPfilename  (char *)    pointer to volume to position filename
 *	(>) PtSfilename  (char *)    pointer to position to sensor filename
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
 *	Matricies must have been created using matCreate.  Files must exist,
 *	be readable and have the correct format.
 *
 *
 *-
 */
long pssLoadSimMatricies(char *VtPfilename, char *PtSfilename)
{
   long status = 0;

   status = matRead(mVolToPosn, VtPfilename);
   if(status == 0)
      status = matRead(mPosnToSens, PtSfilename);

   return(status);
}

/********************************************************************
 *+
 * Routine name:
 *	pssSimM1
 *
 * Function:
 *	Caculates simulated values for position sensors based on 
 *	volume of hydraulic fluid from master cylinders
 *
 * Description:
 *	Takes 6 fluid volumes  inputs a - f
 *	Multiplies them, as a vector, by a 6x6 conversion matrix to produce
 *	six position values.
 *	Multiplies these, as a vector, by a second 6x6 conversion matrix to
 *	produce 6 simulated position sensor readings. Two of these readings 
 *	are halved with half the value being output to two sensors. These are 
 *	output on outputs vala - valh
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
 *	All five matrices must be generated with matCreate.  The 
 *	matrix sizes must be conformal for the multiplication.
 *
 * Deficiencies:
 *	Add alarm signaling of errors
 *
 *-
 */
long pssSimM1( struct genSubRecord *pgsub )
{
	long status = 0 ;
 	/* read in simulated fluid volumes values to matrix */
	MAT_CELL(mSimVolume, 0, 0) = *((double *)pgsub->a);
	MAT_CELL(mSimVolume, 1, 0) = *((double *)pgsub->b);
	MAT_CELL(mSimVolume, 2, 0) = *((double *)pgsub->c);
	MAT_CELL(mSimVolume, 3, 0) = *((double *)pgsub->d);
	MAT_CELL(mSimVolume, 4, 0) = *((double *)pgsub->e);
	MAT_CELL(mSimVolume, 5, 0) = *((double *)pgsub->f);
  
	matMultiply(mVolToPosn, mSimVolume, mSimPosn);
	matMultiply(mPosnToSens, mSimPosn, mSimSensors);

  	*(double *)pgsub->vala = MAT_CELL(mSimSensors, 0, 0) ;
  	*(double *)pgsub->valb = MAT_CELL(mSimSensors, 1, 0) ;
  	*(double *)pgsub->valc = 0 - MAT_CELL(mSimSensors, 2, 0) ;
  	*(double *)pgsub->vald = MAT_CELL(mSimSensors, 2, 0) ;
  	*(double *)pgsub->vale = MAT_CELL(mSimSensors, 3, 0) ;     
  	*(double *)pgsub->valf = MAT_CELL(mSimSensors, 4, 0) ;
  	*(double *)pgsub->valg = MAT_CELL(mSimSensors, 5, 0) ;
  	*(double *)pgsub->valh = MAT_CELL(mSimSensors, 5, 0) ;

	return(status);   
}

/********************************************************************
 *+
 * Routine name:
 *	pssSimPrintMat
 *
 * Function:
 *	prints simulation matricies for diagnostic purposes
 *
 * Function value:
 *	status  (long)    Return status (always 0)
 *
 * External functions:
 *	matPrint  (matLib)    Prints contents of given matrix
 *	printf    (stdio)     Text output
 *
 * Prior requirements:
 *	Matrix must have been created with pssInitSim
 *
 *-
 */
int pssSimPrintMat(void)
{

	printf("\nSimulated Volume Matrix\n");
  	matPrint(mSimVolume);

	printf("\nVol to Posn Conversion Matrix\n");
  	matPrint(mVolToPosn);

	printf("\nSim Posn Matrix\n");
  	matPrint(mSimPosn);
  
	printf("\nPosition to Sensor Conversion Matrix Matrix\n");
  	matPrint(mPosnToSens);
  
	printf("\nSimulated Sensor Matrix\n");
  	matPrint(mSimSensors);
  
   return(0);

}
epicsRegisterFunction(pssSimM1);
epicsRegisterFunction(pssInitSim);
epicsRegisterFunction(pssSimPrintMat);


static const iocshArg pssLoadSimMatArg0 = {"volFile", iocshArgString };
static const iocshArg pssLoadSimMatArg1 = {"posFile", iocshArgString };

static const iocshArg *pssLoadSimMatArgs[] = { &pssLoadSimMatArg0,
					       &pssLoadSimMatArg1 };

static const iocshFuncDef pssLoadSimMatFuncDef =
         {"pssLoadSimMatricies", 2, pssLoadSimMatArgs};

static void pssLoadSimMatCallFunc(const iocshArgBuf *args)
{
   pssLoadSimMatricies(args[0].sval,args[1].sval);
}

static void pssRegisterLoadSimMatCommands(void)
{
      iocshRegister(&pssLoadSimMatFuncDef, pssLoadSimMatCallFunc);
}
epicsExportRegistrar(pssRegisterLoadSimMatCommands);

