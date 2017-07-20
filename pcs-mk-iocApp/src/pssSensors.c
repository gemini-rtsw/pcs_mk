/********************************************************************
 *+
 * Module Name:
 *	pssSensors.c
 *
 * Description:
 *	Passive Support Position Sensor processing module.
 *	Uses LUT to derived position errors.
 *   	Converts M1 position sensor readings to give M1 position in 
 *   	orthogonal coordinates  Used to give absolute and error positions
 *	in orthagonal coordinates. 
 *-
 *
 * $Log: pssSensors.c,v $
 * Revision 1.4  2001/09/07 22:10:08  mbec
 * checking in 3.13
 *
 * Revision 1.2  2001/09/04 19:44:33  mbec
 * removing old files
 *
 * Revision 1.1  1998/11/28 22:41:32  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:51  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:18  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:10  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:23  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.5  1998/06/04 09:23:18  jfm
 * Debug printf's put into position sensor LUT correction routines - jfm
 *
 * Revision 1.4  1998/05/29 13:29:55  jfm
 * sensor LUT correction Zenith limit lowered to 80
 *
 * Revision 1.3  1998/03/21 11:57:56  jfm
 * Range check -- anj
 *
 * Revision 1.2  1997/02/03  15:32:16  jfm
 * Much modified from original
 *
 * Revision 1.1  1996/11/19  10:17:13  jfm
 * Initial CVS version. Some deficiencies in LUT routine
 *
 *
 ********************************************************************/

#define DEBUG 1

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


/* Module variables */

int sensorsDebug = 0;

Matrix	mSensorMatrix; 	/* Scratch pad matrix for sensor values */
Matrix	mSensToPosn;	/* Matrix holding conversion parameters */
Matrix	mSensorPosn ;	/* Scratch pad matrix for coordinate positions*/
Matrix	mSensorLUT;	/* Desired sensor values Vs Zenith angle */

	
/********************************************************************
 *+
 * Routine name:
 *	pssInitSensProc
 *
 * Function:
 *	Initialises all the routines required for position sensor processing
 *	Creates the 4 matricies required for position sensor processing.
 *	Does not read any files or initialise matricies. This routine is the 
 *	initialisation subroutine for the record M1:pss:posnLUTcorrection -- it 
 *	should only be called once after booting or allocated memory will 
 *	be lost.
 *
 *
 * Description:
 *	Allocates memory for the matricies describing 
 *		sensor positions
 *		sensor to position conversion
 *		coordinate position
 *		zenith angle Vs desired sensor values LUT
 *	Prints error message if insufficient memory available
 *	
 * Invocation:
 *	status = pssInitSensProc (psub, process);
 *
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgensub  (struct  genSubRecord *)  multi output subroutine structure.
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
long pssInitSensProc(struct genSubRecord *pgensub)
{
	/* create matricies */
	mSensorMatrix 	= matCreate(PSS_NUM_SENSORS, 1);
	mSensToPosn	= matCreate(PSS_STP_ROWS, PSS_STP_COLS);
	mSensorPosn 	= matCreate(PSS_NUM_POSITIONS, 1);
	mSensorLUT	= matCreate(PSS_NUM_LUT_ZA_TERMS,PSS_NUM_SENSORS);

	if(   	   (mSensorMatrix 	== NULL) 
	   	|| (mSensToPosn 	== NULL) 
	   	|| (mSensorPosn 		== NULL)
	   	|| (mSensorLUT 		== NULL))
	{
		errlogPrintf( "Insufficient memory to create STP matricies");
        	recGblSetSevr(pgensub, PSS_STAT_INITERR, PSS_SEVR_INITERR);
	}
	return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssLoadSTPmatrix
 *
 * Function:
 *	load 'sensor reading to coordinate position' conversion matrix
 *
 * Description:
 *	load 'sensor reading to coordinate position' conversion matrix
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
long pssLoadSTPmatrix(char *filename)
{
	return(matRead(mSensToPosn, filename));
}

/********************************************************************
 *+
 * Routine name:
 *	pssLoadLUTmatrix
 *
 * Function:
 *	load PSS LUT matrix
 *
 * Description:
 *	load PSS LUT matrix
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
long pssLoadLUTmatrix(char *filename)
{
	return(matRead(mSensorLUT, filename));
}


/********************************************************************
 *+
 * Routine name:
 *	pssLoadSensorMatricies
 *
 * Function:
 *	Initiaises 2 matricies used in PSS position sensor processing
 *
 * Description:
 *	loads 'sensor to position' and 'sensor LUT' matricies
 *	called from startup script.
 *
 * Invocation:
 *	status = pssLoadSensorMatricies (STPfilename, sensorLUTfilename);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) STPfilename          (char *)    file loaded into conversion matrix
 *	(>) sensorLUTFilename    (char *)    file to initialise sensor LUTmatrix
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
long pssLoadSensorMatricies(char *STPfilename, char *sensorLUTfilename)
{
	int status = 0;

  	status = pssLoadSTPmatrix(STPfilename);
  	if(!status) 
	{
		status = pssLoadLUTmatrix(sensorLUTfilename);
#if DEBUG
		printf("STP matrix loaded ok\n");
		printf("LUT matrix loaded status =%d\n",status);
#endif
	}
	else
	{
#if DEBUG
		printf("STP matrix not loaded status =\n%d\n",status);
#endif
	}
	return(status);
}
     	
/********************************************************************
 *+
 * Routine name:
 *	pssInitSTPrec
 *
 * Function:
 *	Initialises sensor to position mosub 
 *
 * Function value:
 *	status  (long)    status (always 0)
 * 
 *
 *-
 */
long pssInitSTPrec( struct genSubRecord *pgensub)
{
	return(0);
}

/********************************************************************
 *+
 * Routine name:
 *	pssProcessSTP
 *
 * Function:
 *	Caculates coordinte position from sensor readings
 *
 * Description:
 *	Takes 6 composite position sensor readings from inputs a - f
 *	Multiplies them, as a vector, by the conversion matrix to produce
 *	M1 coordinate postion on outputs vala - valf
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgensub  (struct genSubRecord)    Pointer to mosub record structure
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
long pssProcessSTP( struct genSubRecord *pgensub)
{
	long status = 0 ;
 	/* read in position sensor values to sensor matrix */
	MAT_CELL(mSensorMatrix, 0, 0) = *(double*) pgensub->a;
	MAT_CELL(mSensorMatrix, 1, 0) = *(double*) pgensub->b;
	MAT_CELL(mSensorMatrix, 2, 0) = *(double*) pgensub->c;
	MAT_CELL(mSensorMatrix, 3, 0) = *(double*) pgensub->d;
	MAT_CELL(mSensorMatrix, 4, 0) = *(double*) pgensub->e;
	MAT_CELL(mSensorMatrix, 5, 0) = *(double*) pgensub->f;
  
	matMultiply(mSensToPosn, mSensorMatrix, mSensorPosn);

  	*(double*) pgensub->vala = MAT_CELL(mSensorPosn, 0, 0) ;
  	*(double*) pgensub->valb = MAT_CELL(mSensorPosn, 1, 0) ;
  	*(double*) pgensub->valc = MAT_CELL(mSensorPosn, 2, 0) ;
  	*(double*) pgensub->vald = MAT_CELL(mSensorPosn, 3, 0) ;
  	*(double*) pgensub->vale = MAT_CELL(mSensorPosn, 4, 0) ;     
  	*(double*) pgensub->valf = MAT_CELL(mSensorPosn, 5, 0)  ;

	return(status);   
}

 

/********************************************************************
 *+
 * Routine name:
 *	LUTposition
 *
 * Function:
 *	Returns ideal sensor value for this zenith angle and temperature
 *
 * Description:
 *	Returns ideal position sensor value for this zenith angle and 
 *	temperature. Does a linear interpolation between two nearest LUT 
 *	values. 
 *
 * Invocation:
 *	var = sensorLUTcorrection (float sensorReading, 
 *				  int sensor, 
 *				  float temperature, 
 *				  float temperatureCooeff);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) sensor             (int)      sensor number
 *	(>) za		       (double)	  zenith angle
 *	(>) temperature        (float)    cell temperature
 *	(>) temperatureCooeff  (float)    temperature scaling factor
 *
 * Function value:
 *	lutCorrection  (double)    sensor value for this zenith angle:
 *		STATUS_OK  =>  Ok
 * 
 * External functions:
 *	MAT_CELL  (matLib)    Macro, returns cell value from matrix.
 *
 * External variables:
 *	(!) mSensorLUT  (Matrix)    sensor look up table .
 *
 * Prior requirements:
 *	mSensorLUT must be created and initialised
 *
 * Deficiencies:
 *	Needs additions to handle end of array checks and changeable index 
 *	vlauees, eg 1 deg, 5 deg, etc
 *-
 */
static double LUTposition(	int sensor,
				double za, 
				double temperature, 
				double temperatureCooeff)
{
	double iZa;	/* integer value of truncated elevation */
     
	double base, next, fraction, interp;
	double lutCorrection;
  
	if(sensorsDebug) {
	   printf("LUTposition: sensor %d, zenith angle = %f\n", sensor, za);
	}
	
        /* Get fractional part of za in 'fraction' and integer part in iZa */
	fraction = modf(za, &iZa);

	if(sensorsDebug) {
	   printf("LUTposition: int zenith angle = %f, fract za = %f\n", iZa,
	   fraction);
	}
	
	/* Protection against out-of-range */
	if (iZa <  0.0) iZa = 0.0;
	if (iZa > 80.0) iZa = 80.0; /* NB iZa+1 is used... */

	if(sensorsDebug) {
	   printf("LUTposition: int zenith angle = %f, fract za = %f\n", iZa,
	   fraction);
	}
	
	/* get base value */
	base = MAT_CELL(mSensorLUT, (int)iZa,   sensor - 1);
        next = MAT_CELL(mSensorLUT, (int)iZa+1, sensor - 1);

	/* find value interpolated between base and next value */
	interp = (next - base) * fraction; 
	
	lutCorrection = base + interp;

	if(sensorsDebug) {
	   printf("LUTposition: base= %f, next= %f interp= %f, correction = %f\n"
	   , base, next, interp, lutCorrection);
	}
	
	return(lutCorrection);
}

/********************************************************************
 *+
 * Routine name:
 *	pssProcessLUT
 *
 * Function:
 *	Subtracts ideal sensor readings from actual sensor readings
 *	to produce position error in sensor coordinates
 *	Ideal position is derived from a LUT for the current zenith angle.
 *
 *
 * Invocation:
 *	status = pssProcessLUT (struct genSubRecord *pgensub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgensub  (struct genSubRecord)    Pointer to mosub record structure
 *
 * Function value:
 *	status  (long)    record status
 *		0  =>  Ok
 * 		non-zero => error
 * 
 * Prior requirements:
 *	mSensorLUT must be created and initialised
 *
 * Deficiencies:
 *	.
 *
 *-
 */
long pssProcessLUT( struct genSubRecord *pgensub)
{
	long status = 0 ;

	double temperature;
	double tempCooef;

	double za;

	temperature 		= *(double*) pgensub->h;
	tempCooef 		= *(double*) pgensub->i;
	za			= *(double*) pgensub->g;
  
  	*(double*) pgensub->vala = *(double*) pgensub->a - LUTposition(1, za, temperature, tempCooef);
  	*(double*) pgensub->valb = *(double*) pgensub->b - LUTposition(2, za, temperature, tempCooef);
  	*(double*) pgensub->valc = *(double*) pgensub->c - LUTposition(3, za, temperature, tempCooef);
  	*(double*) pgensub->vald = *(double*) pgensub->d - LUTposition(4, za, temperature, tempCooef);
  	*(double*) pgensub->vale = *(double*) pgensub->e - LUTposition(5, za, temperature, tempCooef); 
  	*(double*) pgensub->valf = *(double*) pgensub->f - LUTposition(6, za, temperature, tempCooef);

	return(status);   
}



/********************************************************************
 *+
 * Routine name:
 *	stpPrintMat
 *
 * Function:
 *	prints sensor matricies for diagnostic purposes
 *
 * Function value:
 *	status  (long)    Return status (always 0)
 *
 * External functions:
 *	matPrint  (matLib)    Prints contents of given matrix
 *	printf    (stdio)     Text output
 *
 * Prior requirements:
 *	Matrix must have been created with pssInitSensorProcessing
 *
 *-
 */
int stpPrintMat(void)
{

	printf("\nSensor Matrix\n");
  	matPrint(mSensorMatrix);

	printf("\nConversion Matrix\n");
  	matPrint(mSensToPosn);

	printf("\nPosition Matrix\n");
  	matPrint(mSensorPosn);
  
	printf("\nSensor LUT Matrix\n");
  	matPrint(mSensorLUT);

   return(0);

}
epicsRegisterFunction(pssProcessSTP);
epicsRegisterFunction(pssProcessLUT);
epicsRegisterFunction(pssInitSensProc);
epicsRegisterFunction(pssInitSTPrec);


static const iocshArg pssLoadSensorMatArg0 = {"stpFile", iocshArgString };
static const iocshArg pssLoadSensorMatArg1 = {"lutFile", iocshArgString };

static const iocshArg *pssLoadSensorMatArgs[] = { &pssLoadSensorMatArg0,
					          &pssLoadSensorMatArg1 };

static const iocshFuncDef pssLoadSensorMatFuncDef =
         {"pssLoadSensorMatricies", 2, pssLoadSensorMatArgs};

static void pssLoadSensorMatCallFunc(const iocshArgBuf *args)
{
   pssLoadSensorMatricies(args[0].sval,args[1].sval);
}

static void pssRegisterLoadSensorMatCommands(void)
{
      iocshRegister(&pssLoadSensorMatFuncDef, pssLoadSensorMatCallFunc);
}
epicsExportRegistrar(pssRegisterLoadSensorMatCommands);
