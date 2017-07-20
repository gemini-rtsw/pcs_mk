/********************************************************************
 *+
 * Module Name:
 *	aoCalc.c
 *
 * Description:
 *	Active Optics subsystem calculation module, which contains
 *	all of the matrix maths needed for the pneumatic supports.
 *
 *-
 *
 * $Log: aoCalc.c,v $
 * Revision 1.13  2004/11/12 00:33:20  gemvx
 * Added support for the Safety Check subroutine.
 *
 * Revision 1.12  2003/08/26 14:24:27  gemvx
 * *** empty log message ***
 *
 * Revision 1.11  2002/06/25 21:26:11  gemvx
 * more logging for overload and volumes unparked
 *
 * Revision 1.10  2001/11/16 22:58:08  mbec
 * support for m1:apssPnuLCOvldCount
 * tells how many actual overloads (not the one over the threshold)
 *
 * Revision 1.9  2001/09/07 22:10:00  mbec
 * checking in 3.13
 *
 * Revision 1.7  2001/09/04 19:44:31  mbec
 * removing old files
 *
 * Revision 1.6  1999/12/03 19:38:24  jmaclean
 * Cast to in in a debug printf to statisfy ppc compiler
 *
 * Revision 1.5  1999/09/18 01:45:47  jmaclean
 * Zeros count of 'moving' actuators when aos is OFF
 *
 * Revision 1.4  1999/01/21 01:56:32  jmaclean
 * Offset matrix added
 *
 * Revision 1.3  1999/01/11 20:12:25  jmaclean
 * *** empty log message ***
 *
 * Revision 1.2  1998/12/17 04:19:34  jmaclean
 * Hyperbola -> parabola now available
 *
 * Revision 1.1  1998/11/28 22:41:01  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:49  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:16  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:45:59  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:19  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.9  1998/03/03 15:19:34  jfm
 * Comments, renamed some routines, fixed aosPnuLoad alarm bug -- anj
 *
 * Revision 1.8  1998/02/11 14:04:24  jfm
 * Interlock header file included because interlock variables removed from m1commands.
 *
 * Revision 1.7  1998/02/02 15:23:36  jfm
 * Replaced assert()s to avoid abort()
 * Added GIS test to aoFastLoop
 * -- anj
 *
 * Revision 1.6  1998/01/30 17:25:29  jfm
 * Added genSub routine to set Freduced for Engineering use.
 * -- anj
 *
 * Revision 1.5  1997/05/01  11:39:08  anj
 * Cosmetic changes only: Modifications to comments and identification
 * of where 6-zone code would go if we were implementing it.
 *
 * Revision 1.4  1997/01/31 14:37:24  anj
 * Various active optics subsystem changes.
 * New matrix C from Myung Cho.
 * Modified engScreens for John's new m1.dl top level.
 *
 * Revision 1.3  1997/01/27 18:10:59  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 * Revision 1.2  1996/10/22 16:10:53  anj
 * Changed zenithAngle input to Degrees.
 * Net Force and Moment calculations are not correct, made some
 * changes (added mDirection, changed positions to 3D), but waiting
 * for the right maths.
 * Some comments fixed.
 *
 * Revision 1.1  1996/10/10 16:25:19  anj
 * Incorporated most of the changes to add the Active Optics fast loop
 * processing and node-box I/O, including the SIMULATE command (some
 * changes not checked in yet).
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
#include <epicsPrint.h>
#include <epicsTime.h>
#include <db_access.h>

#include <subRecord.h>
#include <genSubRecord.h>
#include <math.h>
#include <dbScan.h>
#include <recSup.h>
#include <recGbl.h>
#include <menuCarstates.h>

/* Local includes */

#include "aoCalc.h"
#include "m1commands.h"
#include "m1Interlocks.h"
#include "m1defines.h"

#include "gemLogMsg.h"

/* Global variables, declared in aoCalc.h */

double *pZernikes;	/* 14 Zernike coefficients, mZernikes */
double *pZernikeSum;	/* Sums of 14 Zernike coefficients, mZernikeSum */
double *pFpwfs; 	/* 120 Forces from PWFS integration, mFpwfs */
double *pFreduced;	/* 120 Forces, starting at [1], mFreduced */
double *pPnuLoadCells;	/* 120 Forces, starting at [1], mPnuLoadCells */

/*static int    initSafeCheck=0; */ /* true if the SafeCheckIni has already run */

Matrix mC;		/* 120 x 8, LUT coefficients */
Matrix mR;		/* 120 x 120, Force reduction matrix */
Matrix mM;		/* 120 x 14, Force to generate Zernike modes */
Matrix mPosition;	/* 3 x 120, (x, y, z) of each actuator */
Matrix mDirection;	/* 3 x 120, (x, y, z) of each actuator */
Matrix mFlimits;	/* 120 x 2, min & max actuator forces */
Matrix mOffset;		/* 120 x 1, Offset forces */

/* Module variables */

Matrix mZernikes;	/* 14 x 1, Zernike coefficients */
Matrix mZernikeSum;	/* 14 x 1, Current sum of Zernike coefficients */
Matrix mFpwfs[2];	/* 120 x 1, Forces from PWFS integration */
Matrix mFreduced[2];	/* 120 x 1, Forces for output to CAN */
Matrix mB;		/* 8 x 1, LUT parameters */
Matrix mO;		/* 120 x 1, Over-range forces */
Matrix mFreductions;	/* 120 x 1, Amount to reduce each force */
Matrix mFvector;	/* 3 x 120, Actuator force vectors */
Matrix mNetF;		/* 3 x 1, net Force on mirror */
Matrix mMoment; 	/* 3 x 120, Actuator moments */
Matrix mNetM;		/* 3 x 1, net Moment on mirror */
Matrix mPnuLoadCells;	/* 120 x 1, Pneumatic Load Cell readings */

int activeFpwfs;	/* 0 or 1, Indicates which mFpwfs is active */
int activeFreduced;	/* 0 or 1, Indicates which mFreduced is active */

epicsMutexId aoLock;	/* actuator forces read task Mutex */


/********************************************************************
 *+
 * Routine name:
 *	aosBoot
 *
 * Function:
 *	Initialise the Active Optics subsystem
 *	creating matrices, allocating memory etc.  Does not read any data
 *	files or initialise matrix values however.  This routine is the 
 *	initialisation subroutine for the record M1:aos:FastLoop -- it 
 *	should only be called once after booting or allocated memory will 
 *	be lost.
 *
 *
 * Invocation:
 *	status = aosBoot (psub, process);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub  (struct subRecord *)  Subroutine Record structure.
 *	(>) process  ((*)())  Record process routine pointer, not used.
 *
 * Function value:
 *	status  (long)    Always returns 0, ignored by recSub.
 * 
 * External functions:
 *	matCreate     (matrixLib)  Allocate memory and initialise matrix.
 *	errMessage    (iocCore)    Report errors to console & log.
 *	recGblSetSevr (iocCore)    Set record alarm state & severity.
 *
 * External variables:
 *	(<) mB              (Matrix)  Workspace, LUT parameters.
 *	(<) mC              (Matrix)  LUT coefficients.
 *	(<) mM              (Matrix)  Zernike to Force coefficients.
 *	(<) mO              (Matrix)  Workspace, over-limit forces.
 *	(<) mR              (Matrix)  Force reduction matrix.
 *	(<) mDirection      (Matrix)  Direction of each actuator force.
 *	(<) mFlimits        (Matrix)  Min & Max actuator forces.
 *	(<) mFpwfs       (Matrix[2])  Forces from PWFS calculation.
 *	(<) mFreduced    (Matrix[2])  Forces to send to actuators.
 *	(<) mFreductions    (Matrix)  Workspace, reduction forces.
 *	(<) mPosition       (Matrix)  Position of each actuator.
 *	(<) mNetF           (Matrix)  Workspace, net force.
 *	(<) mNetM           (Matrix)  Workspace, net moment.
 *	(<) mFvector        (Matrix)  Workspace, actuator force vectors.
 *	(<) mMoment         (Matrix)  Workspace, actuator moments.
 *	(<) mZernikes       (Matrix)  Zernike coefficients.
 *	(<) mPnuLoadCells   (Matrix)  Pneumatic Load Cell readings.
 *	(<) mOffset         (Matrix)  Offset forces.
 *	(<) pPnuLoadCells (double *)  Pointer to Load Cell values.
 *	(<) pFreduced     (double *)  Pointer to actuator demand values.
 *	(<) pZernikes     (double *)  Pointer to Zernike coefficients.
 *	(<) pZernikeSum   (double *)  Pointer to Zernike coefficient sums.
 *	(<) activeFpwfs        (int)  Which mFpwfs matrix to use.
 *	(<) activeFreduced     (int)  Which mFreduced matrix to use.
 *
 * Prior requirements:
 *	None.
 *
 * Deficiencies:
 *	.
 *
 *-
 */

/* long aosBoot(struct subRecord *psub, long (*process)()) { */
 long aosBoot() {
   /* Create all the matrices */
    mB            = matCreate(AO_NUM_LUTPARAMS, 1);
    mC            = matCreate(AO_NUM_ACTUATORS, AO_NUM_LUTPARAMS);
    mM            = matCreate(AO_NUM_ACTUATORS, AO_NUM_ZERNIKES);
    mO            = matCreate(AO_NUM_ACTUATORS, 1);
    mR            = matCreate(AO_NUM_ACTUATORS, AO_NUM_ACTUATORS);
    mFpwfs[0]     = matCreate(AO_NUM_ACTUATORS, 1);
    mFpwfs[1]     = matCreate(AO_NUM_ACTUATORS, 1);
    mFreduced[0]  = matCreate(AO_NUM_ACTUATORS, 1);
    mFreduced[1]  = matCreate(AO_NUM_ACTUATORS, 1);
    mFreductions  = matCreate(AO_NUM_ACTUATORS, 1);
    mFlimits      = matCreate(AO_NUM_ACTUATORS, 2);
    mFvector      = matCreate(3, AO_NUM_ACTUATORS);
    mMoment       = matCreate(3, AO_NUM_ACTUATORS);
    mNetF         = matCreate(3, 1);
    mNetM         = matCreate(3, 1);
    mPosition     = matCreate(3, AO_NUM_ACTUATORS);
    mDirection    = matCreate(3, AO_NUM_ACTUATORS);
    mZernikes     = matCreate(AO_NUM_ZERNIKES, 1);
    mZernikeSum   = matCreate(AO_NUM_ZERNIKES, 1);
    mPnuLoadCells = matCreate(AO_NUM_ACTUATORS, 1);
    mOffset       = matCreate(AO_NUM_ACTUATORS, 1);
    
    /* Initialise the array indexes and pointers */
    activeFreduced = 0;
    activeFpwfs    = 0;
    pZernikes = MAT_ADDR(mZernikes);
    pZernikeSum = MAT_ADDR(mZernikeSum);
    pFpwfs = MAT_ADDR(mFpwfs[activeFpwfs]);

    /* see comments in aoFastLoop below about setting pFreduced */
    pFreduced = MAT_ADDR(mFreduced[activeFreduced]) - 1;
    pPnuLoadCells = MAT_ADDR(mPnuLoadCells) - 1;
   
    aoLock = epicsMutexCreate();
 
    /* Check everything went Ok */
    if ((mOffset       == NULL) ||
        (mPnuLoadCells == NULL) ||
        (mZernikes     == NULL) ||
        (mZernikeSum   == NULL) ||
        (mDirection    == NULL) ||
        (mPosition     == NULL) ||
        (mNetM         == NULL) ||
        (mNetF         == NULL) ||
        (mMoment       == NULL) ||
        (mFvector      == NULL) ||
        (mFlimits      == NULL) ||
        (mFreductions  == NULL) ||
        (mFreduced[1]  == NULL) ||
        (mFreduced[0]  == NULL) ||
        (mFpwfs[1]     == NULL) ||
        (mFpwfs[0]     == NULL) ||
        (mR            == NULL) ||
        (mO            == NULL) ||
        (mM            == NULL) ||
        (mC            == NULL) ||
        (mB            == NULL)) {
        errMessage(0, "aosBoot: Matrix creation failed");
        /* recGblSetSevr(psub, AO_STAT_INITERR, AO_SEVR_INITERR); */
    }
    
    return 0;
}


/********************************************************************
 *+
 * Routine name:
 *	aoZeroFigure
 *
 * Function:
 *	Sets Fpwfs to zero
 *	to clear the integrated force pattern from the PWFS.
 *
 * Invocation:
 *	status = aoZeroFigure (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub (struct subRecord *)    Subroutine Record structure
 *
 * Function value:
 *	status  (long)    Always returns 0.
 * 
 * External variables:
 *	(!) mFpwfs  (Matrix[2])  Forces from PWFS calculation.
 *	(!) activeFpwfs   (int)  Which mFpwfs matrix to use.
 *
 * Prior requirements:
 *	Create matrices by calling aosBoot.
 *
 * Deficiencies:
 *	.
 *
 *-
 */

long aoZeroFigure(struct subRecord *psub) {
    Matrix mFoutput = mFpwfs[1 - activeFpwfs];
    
    /* Set all elements to zero */
    matZero(mFoutput);
    matZero(mZernikeSum);
    
    /* Switch matrices */
    activeFpwfs = 1 - activeFpwfs;
    pFpwfs = MAT_ADDR(mFoutput);
    
    /* Done! */
    return 0;
}


/********************************************************************
 *+
 * Routine name:
 *	aoSlowLoop
 *
 * Function:
 *	Integrates a new set of Zernikes into Fpwfs
 *	for use when the fast loop next processes.
 *
 * Invocation:
 *	status = aoSlowLoop (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub (struct subRecord *)    Subroutine Record structure
 *	(>) psub->a   (double)	Zernike Scaling factor
 *	(>) psub->b   (double)  Flag, non-zero when PSS in 6-zone mode
 *	(<) psub->val (double)  Command Status value
 *
 * Function value:
 *	status  (long)    Always returns 0.
 * 
 * External functions:
 *	matScale      (matrixLib)  Matrix scaling.
 *	matMultiply   (matrixLib)  Matrix multiplication.
 *	matAdd        (matrixLib)  Matrix addition.
 *
 * External variables:
 *	(!) mZernikes  (Matrix)  New Zernike coefficients.
 *	(>) mM         (Matrix)  Zernike to Force coefficients.
 *	(!) mFpwfs  (Matrix[2])  Forces from PWFS calculation.
 *	(!) activeFpwfs   (int)  Which mFpwfs matrix to use.
 *
 * Prior requirements:
 *	Create matrices by calling aosBoot, and set values.
 *
 * Deficiencies:
 *	PSS 6-zone mode not yet implemented (see SDD 4.1.5.2.1).
 *
 *-
 */

long aoSlowLoop(struct subRecord *psub) {
    Matrix mFoutput = mFpwfs[1 - activeFpwfs];
    
    /* Scale the Zernike coefficients */
    matScale(mZernikes, psub->a, mZernikes);

    /* ... Insert PSS 6-zone code in here ... */
    
    /* Calculate the force due to these scaled Zernikes */
    matMultiply(mM, mZernikes, mFoutput);
    
    /* Then integrate with the old Fpwfs */
    matAdd(mFoutput, mFpwfs[activeFpwfs], mFoutput);
    
    /* Switch matrices */
    activeFpwfs = 1 - activeFpwfs;
    pFpwfs = MAT_ADDR(mFoutput);
    
    /* Set cmd status (always OK at present) */
    psub->val = menuCarstatesIDLE;
    
    /* Done! */
    return 0;
}


/********************************************************************
 *+
 * Routine name:
 *	aoFastLoop
 *
 * Function:
 *	Calculate Freduced for a new elevation angle
 *	incorporating Fpwfs and performing zero net force & moment 
 *	check.  This routine implements all of the functions of the 
 *	1 second loop given in the Gemini PCS SDD Figure 4-10.  It is 
 *	executed by the subroutine record M1:aos:aoFastLoop which is 
 *	processed at the 1 second scan rate.  The VAL field of the 
 *	subroutine record gives the number of times the Force reduction 
 *	process had to be used, up to a maximum limit.  This permits the 
 *	record alarm checking to be used to flag errors if this grows 
 *	too big.
 *
 * Invocation:
 *	status = aoFastLoop (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub (struct subRecord *)    Subroutine Record structure
 *	(>) psub->a   (double)	Zenith Angle in Degrees
 *	(>) psub->b   (double)	Current mirror temperature in Celcius
 *	(>) psub->c   (double)	Mirror polishing temperature in Celcius
 *	(>) psub->d   (double)	Reduction loop count alarm limit
 *	(>) psub->e   (double)	Force reduction coefficient K
 *	(>) psub->f   (double)	Net Force limit, = 0.0 for no check
 *	(>) psub->g   (double)	Net Moment limit, = 0.0 for no check
  *	(>) psub->h   (double)	value for mB[5]
 *	(>) psub->i   (double)	value for mB[6]
 *	(>) psub->j   (double)	value for mB[7], = 1 for parabola
*	(<) psub->val (double)	Force reduction loop count
 *
 * Function value:
 *	status  (long)    Always returns 0.
 * 
 * External functions:
 *	matMultiply   (matrixLib)  Matrix multiplication.
 *	matAdd        (matrixLib)  Matrix addition.
 *	matScale      (matrixLib)  Matrix scaling.
 *	matCross      (matrixLib)  Matrix cross-product.
 *	recGblSetSevr (iocCore)    Set record alarm state & severity.
 *
 * External variables:
 *	(!) mB           (Matrix)  Workspace, LUT parameters.
 *	(>) mC           (Matrix)  LUT coefficients.
 *	(>) mFpwfs    (Matrix[2])  Forces from PWFS calculation.
 *	(>) activeFpwfs     (int)  Which mFpwfs matrix to use.
 *	(<) mFreduced (Matrix[2])  Forces to send to actuators.
 *	(!) activeFreduced  (int)  Which mFreduced matrix to use.
 *	(>) mFlimits     (Matrix)  Min & Max actuator forces.
 *	(!) mO           (Matrix)  Workspace, over-limit forces.
 *	(>) mR           (Matrix)  Force reduction matrix.
 *	(!) mFreductions (Matrix)  Workspace, reduction forces.
 *	(<) mPosition    (Matrix)  Position of each actuator.
 *	(<) mDirection   (Matrix)  Direction of each actuator force.
 *	(!) mNetF        (Matrix)  Workspace, net force.
 *	(!) mNetM        (Matrix)  Workspace, net moment.
 *	(!) mFvector     (Matrix)  Workspace, actuator force vectors.
 *	(!) mMoment      (Matrix)  Workspace, actuator moments.
 *	(<) pFreduced  (double *)  Pointer to actuator demand values.
 *	(>) mOffset      (Matrix)  Offset forces.
 *
 * Prior requirements:
 *	Create matrices by calling aosBoot, and set values.
 *
 * Deficiencies:
 *	.
 *
 *-
 */

long aoFastLoop(struct subRecord *psub) {
    int actuator, overCount, redCount;
    Matrix mFdemand = mFreduced[1-activeFreduced];
    double zenithAngle = psub->a * DEGREES_TO_RADIANS;
    
    /* Freeze demands if interlocked */
    if (GISestop || GISquake) return 0;
    
    /* Construct the parameter matrix B */
    MAT_CELL(mB, 0, 0) = 1.0;
    MAT_CELL(mB, 1, 0) = sin(zenithAngle);
    MAT_CELL(mB, 2, 0) = 1.0 - cos(zenithAngle);
    MAT_CELL(mB, 3, 0) = psub->b - psub->c ;	/* temperature differential */
    MAT_CELL(mB, 4, 0) = 1.0;
    MAT_CELL(mB, 5, 0) = psub->h;
    MAT_CELL(mB, 6, 0) = psub->i;
    MAT_CELL(mB, 7, 0) = psub->j;
    
    /* Now do the LUT calculation */
    matMultiply(mC, mB, mFdemand);
    
     /* Add the offset forces */
    matAdd(mFdemand, mOffset, mFdemand);

   /* Add the latest PWFS forces */
    matAdd(mFdemand, mFpwfs[activeFpwfs], mFdemand);
    
    /* Count how many times we need to use Force reduction */
    redCount = 0;
    
    do {
	/* Now we create the over-range vector, counting non-zero values */
	overCount = 0;
	for (actuator = 0; actuator < AO_NUM_ACTUATORS; actuator++) {
	    register double force = MAT_CELL(mFdemand, actuator, 0);
	    
	    if (force < MAT_CELL(mFlimits, actuator, 0)) {
		MAT_CELL(mO,actuator,0) = force - MAT_CELL(mFlimits,actuator,0);
		overCount++;
	    } else if (force > MAT_CELL(mFlimits, actuator, 1)) {
		MAT_CELL(mO,actuator,0) = force - MAT_CELL(mFlimits,actuator,1);
		overCount++;
	    } else {
		MAT_CELL(mO, actuator, 0) = 0.0;
	    }
	}
	
	/* Did anything exceed the limit? */
	if (overCount > 0) {
	    /* We need to do some force reduction */
	    matMultiply(mR, mO, mFreductions);
	    matScale(mFreductions, -psub->e, mFreductions);
	    matAdd(mFdemand, mFreductions, mFdemand);

	    /* Keep track */
	    redCount++;
	}
    } while ((overCount > 0) && ((double) redCount <= psub->d));
    
    /* Export the loop count in case anyone's intereted */
    psub->val = (double) redCount;
    
    if (psub->f > 0.0) {
        /* Do the zero net force check */
        matMultiply(mDirection, mFdemand, mNetF);
                
        /* Check for zero */
        if ((fabs(MAT_CELL(mNetF, 0, 0)) > psub->f) || 
            (fabs(MAT_CELL(mNetF, 1, 0)) > psub->f) ||
            (fabs(MAT_CELL(mNetF, 2, 0)) > psub->f)) {
            /* Ring the Alarum Bells  (Macbeth) */
            recGblSetSevr(psub, AO_STAT_FORCECHK, AO_SEVR_FORCECHK);
            return 0;
        }
    }
    
    if (psub->g > 0.0) {
        /* Do the zero net moment check */
        
        /* Calculate force vector from magnitude and direction */
    	matVScale(mDirection, mFdemand, mFvector);
    	
        /* Actuator position cross force vector equals moment */
        matCross(mPosition, mFvector, mMoment);
        
        /* Sum all moments to give net moment */
        matZero(mNetM);
        for (actuator = 0; actuator < AO_NUM_ACTUATORS; actuator++) {
            MAT_CELL(mNetM, 0, 0) += MAT_CELL(mMoment, 0, actuator);
            MAT_CELL(mNetM, 1, 0) += MAT_CELL(mMoment, 1, actuator);
            MAT_CELL(mNetM, 2, 0) += MAT_CELL(mMoment, 2, actuator);
        }
        
        /* Check for zero */
        if ((fabs(MAT_CELL(mNetM, 0, 0)) > psub->g) || 
            (fabs(MAT_CELL(mNetM, 1, 0)) > psub->g) ||
            (fabs(MAT_CELL(mNetM, 2, 0)) > psub->g)) {
            /* Fire, Fire! */
            recGblSetSevr(psub, AO_STAT_MOMENTCHK, AO_SEVR_MOMENTCHK);
            return 0;
        }
    }
    
    /*
     * The next two actions need to be atomic, ie protected from being
     * separated by other record activity.
     */
   /* taskLock(); */
   
     epicsMutexLock(aoLock);
  
    /*
     * Now switch pFreduced to point to our new matrix.
     * Note that because the box numbers start from 1 the M1:aos:Freduced 
     * records which use vxWorks variable support have to index into this 
     * array starting from 1.  To get this right, pFreduced[1] must refer 
     * to the first element of this matrix which is in the zero'th cell, 
     * so we actually point pFreduced to one element *before* the start 
     * of the real data.  Although not strictly portable C, this should
     * not cause any problems under most CPU architectures.
     */
    pFreduced = MAT_ADDR(mFdemand) - 1;
    
    /* We also switch Freduced matrices */
    activeFreduced = 1 - activeFreduced;
    
    /* End of atomic section */
   /* taskUnlock(); */
   
     epicsMutexUnlock(aoLock);
    
    /* Finished! */
    return 0;
}


/********************************************************************
 *+
 * Routine name:
 *	aoPnuLoad
 *
 * Function:
 *	Combines Pnumatic Load Cell readings
 *	with the force demands and counts how many are out of tolerance.
 *
 * Invocation:
 *	status = aoPnuLoad (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub (struct subRecord *)    Subroutine Record structure
 *	(>) psub->a   (double)	Max acceptable force error in Newtons
 *	(>) psub->b   (double)  Number of actuators allowed out of tolerance
 *	(<) psub->c   (double)  aos on/off indication
 *	(<) psub->l   (double)  Logical "in position" value
 *	(<) psub->val (double)  Number of actuators out of tolerance
 *
 * Function value:
 *	status  (long)    Always returns 0.
 * 
 * External functions:
 *	function1  (library name)    What this called function does.
 *
 * External variables:
 *	(<) mPnuLoadCells   (Matrix)  Pneumatic Load Cell readings.
 *	(<) mFreduced    (Matrix[2])  Forces to send to actuators.
 *	(<) activeFreduced     (int)  Which mFreduced matrix to use.
 *
 * Prior requirements:
 *	Create matrices by calling aosBoot, and set values.
 *
 * Deficiencies:
 *	Algorithm for inPosition not yet agreed by Gemini.
 *
 *-
 */

long aoPnuLoad(struct subRecord *psub) {
    int actuator;
    double count = 0.0;
    Matrix mFdemand = mFreduced[activeFreduced];

    if (psub->c == ON) {    
        for (actuator = 0; actuator < AO_NUM_ACTUATORS; actuator++) {
    	    if (fabs(MAT_CELL(mFdemand, actuator, 0) - 
    	             MAT_CELL(mPnuLoadCells, actuator, 0)) > psub->a) {
    	        count++;
    	    }
        }
    }
    else {
        count = 0;     /* aos is off so we have no 'moving' actuators */
    }
    
    psub->val = count;
    
    if (count > psub->b) {
	/* Not in position */
    	psub->l = 0.0;
	recGblSetSevr(psub, HIGH_ALARM, MINOR_ALARM);
    } else {
	/* Got there! */
    	psub->l = 1.0;
    }
    
    return 0;
}


/********************************************************************
 *+
 * Routine name:
 *	aoSafeCheck
 *
 * Function:
 *	Monitor aoMoving and turn aos Off if # moving stays above threshhold
 *  for longer than timelimit seconds.
 *
 * Invocation:
 *	status = aoSafeCheck (psub);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) psub (struct subRecord *)    Subroutine Record structure
 *	(>) psub->a   (double)	Alarm threshhold fro # moving
 *	(>) psub->b   (double)  Max time allowed for #moving to be above threshhold
 *	(<) psub->c   (double)  aos on/off indication
 *	(>) psub->d   (double)  num actuators moving
 *	(<) psub->aos (double)  output aos state
 *	(<) psub->dis (double)  scan disable for aoSafeCheckOut
 *
 * Function value:
 *	status  (long)    Always returns 0.
 * 
 * External functions:
 *	function1  (library name)    What this called function does.
 *
 * External variables:
 *
 * Prior requirements:
 *
 * Deficiencies:
 *
 *-
 */

long aoSafeCheckIni(struct subRecord *psub) {

  /*printf("\naoSafeCheckIni ... Initializing ");*/
  psub->e = 0;     /* use spare input to keep track of start time */
  psub->f = 0;     /* use spare input to keep track of time above limit */
 
  return 0;
}

long aoSafeCheck(struct subRecord *psub) {

  double safeLimit = psub->a;
  double timeLimit = psub->b;
  double aosOn     = psub->c;
  double numMoving = psub->d;
  double timeStart = psub->e;
  double timeCount = psub->f;
  epicsTimeStamp startTime;           /* system time at start of task     */
  epicsTimeStamp currentTime;         /* system time right now            */

  psub->l = 1; /* output disable */
  
  if (aosOn == ON) { 
    if (numMoving > safeLimit) {
      if (timeStart == 0) {
	epicsTimeGetCurrent(&startTime); 
	timeStart = startTime.secPastEpoch;
 	psub->e = timeStart;
     } else {
	epicsTimeGetCurrent(&currentTime); 
/*	timeCount = epicsTimeDiffInSeconds(&currentTime, &startTime); */
	timeCount = currentTime.secPastEpoch - timeStart;
	psub->f = timeCount;
      }
       /* printf("\naoSafeCheck: numMoving= %f, timeStart= %f, timeCount= %f\n",numMoving, timeStart, timeCount); */
      if (timeCount > timeLimit) {
	printf("\naoSafeCheck: turning aos OFF");
	psub->l = 0; /* output enable */
	psub->k = 0; /* output aosOn demand */
	timeStart = 0;
	timeCount = 0;
	psub->e = timeStart;
	psub->f = timeCount;
      }
    } else {
      timeStart = 0;
      timeCount = 0;
      psub->e = timeStart;
      psub->f = timeCount;
    }
  }

  return 0;
}


/********************************************************************
 *+
 * Routine name:
 *	aoSetFreduced
 *
 * Function:
 *	Sets Pneumatic demand matrix
 *	according to an engineering input.  This routine is called
 *	by the aos:setFreduced genSub record, and sets the next
 *	Freduced matrix to either the constant given in field B, or
 *	the array given in field C.  Field A selects which input is
 *	to be used, 0 = Single Constant.
 *
 * Invocation:
 *	status = aoSetFreduced (pgen);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) pgen->a  (short *)   input type, 0 = scalar
 *	(>) pgen->b  (double *)  scalar input value
 *	(>) pgen->c  (double *)  vector[120] input value
 *
 * Function value:
 *	status  (long)    Not used, returns zero.
 * 
 * External variables:
 *	(<) mFreduced (Matrix[2])  Forces to send to actuators.
 *	(!) activeFreduced  (int)  Which mFreduced matrix to use.
 *	(<) pFreduced  (double *)  Pointer to actuator demand values.
 *
 * Prior requirements:
 *	Create matrices by calling aosBoot, and set values.
 *
 * Deficiencies:
 *	.
 *
 *-
 */

long aoSetFreduced(struct genSubRecord *pgen) {
    int actuator;
    Matrix mFdemand = mFreduced[1-activeFreduced];
    
 /*    if ((pgen->fta != DBF_SHORT) ||
    	(pgen->ftb != DBF_DOUBLE) ||
    	(pgen->ftc != DBF_DOUBLE) || */
    	if (*(short *)pgen->a && (pgen->noc != AO_NUM_ACTUATORS)) {
    	printf("Invalid input to aoSetFreduced (NOC=%d)\n", (int)pgen->noc);
     	printf("Invalid input to aoSetFreduced (A=%d)\n", *(short *)pgen->a);
     	printf("Invalid input to aoSetFreduced (ACT=%d)\n", AO_NUM_ACTUATORS);
   	return 0;
    }
     
    if (*(short *)pgen->a) {
    	/* Array[120] */
	printf("aoSetFreduced: Array\n");
    	for (actuator = 0; actuator < AO_NUM_ACTUATORS; actuator++) {
    	    MAT_CELL(mFdemand, actuator, 0) = ((double *)pgen->c)[actuator];
    	}
    } else {
    	/* Single constant */
	printf("aoSetFreduced: Single\n");
    	for (actuator = 0; actuator < AO_NUM_ACTUATORS; actuator++) {
    	    MAT_CELL(mFdemand, actuator, 0) = *(double *)pgen->b;
    	}
    }
    
    /*
     * The next two actions need to be atomic, ie protected from being
     * separated by other record activity.
     */
    /* taskLock(); */
     epicsMutexLock(aoLock);
    
    /* Now switch pFreduced to point to our new matrix. */
    pFreduced = MAT_ADDR(mFdemand) - 1;
    
    /* We also switch Freduced matrices */
    activeFreduced = 1 - activeFreduced;
    
    /* End of atomic section */
    /* taskUnlock(); */
     epicsMutexUnlock(aoLock);
    
    /* Finished! */
    return 0;
}

/********************************************************************
 *+
 * Routine name:
 *	aoZernikeSum
 *
 * Function:
 *	Puts current sum of zernike demands to record outputs so that
 *	they can be displayed
 *
 * Invocation:
 *	status = aoZernikeSum (pgen);
 *
 * Parameters: (">" input, "!" modified, "<" output) 
 *	(<) pgsub->vala  (double *)   Zernike term 1 
 *	(<) pgsub->valb  (double *)   Zernike term 2 
 *	(<) pgsub->valc  (double *)   Zernike term 3 
 *	(<) pgsub->vald  (double *)   Zernike term 4 
 *	(<) pgsub->vale  (double *)   Zernike term 5 
 *	(<) pgsub->valf  (double *)   Zernike term 6 
 *	(<) pgsub->valg  (double *)   Zernike term 7 
 *	(<) pgsub->valh  (double *)   Zernike term 8 
 *	(<) pgsub->vali  (double *)   Zernike term 9 
 *	(<) pgsub->valj  (double *)   Zernike term 10 
 *	(<) pgsub->valk  (double *)   Zernike term 11 
 *	(<) pgsub->vall  (double *)   Zernike term 12 
 *	(<) pgsub->valm  (double *)   Zernike term 13 
 *	(<) pgsub->valn  (double *)   Zernike term 14 
 *
 * Function value:
 *	status  (long)    Not used, returns zero.
 * 
 * External variables:
 *	(!) mZernikeSum  MAtrix holindg sums of individual Zernike terms.
 *
 * Prior requirements:
 *	Create matrices by calling aosBoot, and set values.
 *
 * Deficiencies:
 *	.
 *
 *-
 */

long aoZernikeSum(struct genSubRecord *pgsub) {
   *(double *)pgsub->vala = MAT_CELL(mZernikeSum,0,0);
   *(double *)pgsub->valb = MAT_CELL(mZernikeSum,1,0);
   *(double *)pgsub->valc = MAT_CELL(mZernikeSum,2,0);
   *(double *)pgsub->vald = MAT_CELL(mZernikeSum,3,0);
   *(double *)pgsub->vale = MAT_CELL(mZernikeSum,4,0);
   *(double *)pgsub->valf = MAT_CELL(mZernikeSum,5,0);
   *(double *)pgsub->valg = MAT_CELL(mZernikeSum,6,0);
   *(double *)pgsub->valh = MAT_CELL(mZernikeSum,7,0);
   *(double *)pgsub->vali = MAT_CELL(mZernikeSum,8,0);
   *(double *)pgsub->valj = MAT_CELL(mZernikeSum,9,0);
   *(double *)pgsub->valk = MAT_CELL(mZernikeSum,10,0);
   *(double *)pgsub->vall = MAT_CELL(mZernikeSum,11,0);
   *(double *)pgsub->valm = MAT_CELL(mZernikeSum,12,0);
   *(double *)pgsub->valn = MAT_CELL(mZernikeSum,13,0);
   
   return(0);
}


/************************************************************************/
/*									*/
/*									*/
/*		 	Pneumatic Load cell processing 			*/
/*									*/
/*									*/
/************************************************************************/

/********************************************************************
 *+
 * Routine name:
 *	apssPnuLCOvldProc
 *
 * Function:
 *	check pneumatic load cell overload
 *
 * Invocation:
 *	status =  apssPnuLCOvldProc(pgsub);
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
 *	(>) mPnuLoadCells  (Matrix)    Vector of the 120 load cell values.
 *
 * Prior requirements:
 *	mPnuLoadCells must be initilaised by calling pssBoot.
 *
 * Deficiencies:
 *	mAxPnuLcStates should be used to exclude load cells that are known to 
 *	be faulty.
 *
 *-
 */
long apssPnuLCOvldProc(struct genSubRecord *pgsub)
{
   double lcAlarmLevel;
   int lcAlarmStatus;			         /* alarm flags */
   double lcAlarmLimit;			         /* alarm flags */
   int i;					               /* loop counters */
    Matrix mFdemand = mFreduced[activeFreduced];
   double rms=0.0;
   double mean=0.0;
   double variance=0.0;
   double sigma=0.0;
   double sigmadelta;
   long sigmaAlaramCount;
   long aoon;
   
   lcAlarmStatus = 0;
   sigmaAlaramCount = 0;			

   lcAlarmLevel = *(double *)pgsub->a;	   /* get current limits */
   lcAlarmLimit = *(double *)pgsub->b;	   /* how many cells needed before an alarms raised */
   aoon         = *(long *)pgsub->c;	   /* ao is on */
   sigmadelta   = *(double *)pgsub->d;	   /* sigmadelta */
   
   
   for( i=0 ; i < AO_NUM_ACTUATORS ; i++) {
         if ( (((double*)(pgsub->valc))[1+i]= MAT_CELL(mPnuLoadCells, i, 0)) > lcAlarmLevel) {
            lcAlarmStatus++;
            }
         
         /* compute the rms */
         rms += (MAT_CELL(mFdemand, i, 0)- 
    	             MAT_CELL(mPnuLoadCells, i, 0))*(MAT_CELL(mFdemand, i, 0)- 
    	             MAT_CELL(mPnuLoadCells, i, 0));
         mean += (MAT_CELL(mFdemand, i, 0)- 
    	             MAT_CELL(mPnuLoadCells, i, 0));
         }
   
   *(long *)pgsub->vali=(!aoon);
   if (aoon) {
   	
   	mean = mean/AO_NUM_ACTUATORS;
   	for( i=0 ; i < AO_NUM_ACTUATORS ; i++) {
     		variance += ((MAT_CELL(mFdemand, i, 0)- 
    	             MAT_CELL(mPnuLoadCells, i, 0)) - mean)*((MAT_CELL(mFdemand, i, 0)- 
    	             MAT_CELL(mPnuLoadCells, i, 0)) - mean);
   		}
   	sigma=sqrt(variance/AO_NUM_ACTUATORS);
   
	for( i=0 ; i < AO_NUM_ACTUATORS ; i++) {
        	((double*)(pgsub->valf))[1+i]= fabs((MAT_CELL(mFdemand, i, 0)- MAT_CELL(mPnuLoadCells, i, 0))) - sigma;
        	if (fabs(((double*)(pgsub->valf))[1+i]) > sigmadelta * sigma) {
    	             sigmaAlaramCount++;
    	             };
    	    }
    	((double*)(pgsub->valf))[0]=sigma;
    	if (sigmaAlaramCount) {
    	    *(long *)pgsub->valg = 0;
    	    }
    	else {
    	    *(long *)pgsub->valg = 1;
    	    }
    	
    	
    	/* rms */
    	*(double *)pgsub->vale = sqrt(rms/AO_NUM_ACTUATORS);
    	
    	/* sigma */
    	*(double *)pgsub->valh = sigma;
    	
    	
    	}
    else {
    	*(long *)pgsub->valg = 1;
    	}
    
    
         
   ((double*)(pgsub->valc))[0]=lcAlarmStatus;

   if (lcAlarmStatus > (int) lcAlarmLimit ) {
      *(double *)pgsub->vala = lcAlarmStatus;
      *(long*)(pgsub->vald)=0;  /*archive */
      }
   else {
      *(double *)pgsub->vala = 0;
      *(long*)(pgsub->vald)=1;  /*do not archive */
      }

   /* keep this one for archiving */   
   *(double *)pgsub->valb = lcAlarmStatus;
   
   if (lcAlarmStatus) {
      gemLogMsg(GEMLOG_ERR,"%d pnu loadcell(s) overloaded !\n",lcAlarmStatus);
      *(long*)(pgsub->vald)=0;  /*archive */
      }
   return(0);
}

int readMatricies(void)
{

   matRead(mC, "./data/mCnull.mat");
   matRead(mM, "./data/mMsmooth.mat");
   matRead(mR, "./data/mR.mat");
   matRead(mPosition, "./data/mPosition.mat");
   matRead(mDirection, "./data/mDirection.mat");
   matRead(mFlimits, "./data/mFlimits.mat");
   
   return(0);

}

epicsRegisterFunction(aoPnuLoad);
epicsRegisterFunction(aoSafeCheck);
epicsRegisterFunction(aoSetFreduced);
epicsRegisterFunction(aoFastLoop);
epicsRegisterFunction(apssPnuLCOvldProc);
epicsRegisterFunction(aoSlowLoop);
epicsRegisterFunction(aoZeroFigure);
epicsRegisterFunction(aoZernikeSum);
epicsRegisterFunction(aoSafeCheckIni);

/* static const iocshArg aosBootArg0 = {};

static const iocshArg *aosBootArgs[] = { };
 */
static const iocshFuncDef aosBootFuncDef =
         {"aosBoot", 0, NULL};

static void aosBootCallFunc(const iocshArgBuf *args)
{
   aosBoot();
}

static void gemRegisterAosBootCommands(void)
{
      iocshRegister(&aosBootFuncDef, aosBootCallFunc);
}
epicsExportRegistrar(gemRegisterAosBootCommands);



static const iocshFuncDef readMatriciesFuncDef =
         {"readMatricies", 0, NULL};

static void readMatriciesCallFunc(const iocshArgBuf *args)
{
   readMatricies();
}

static void gemRegisterReadMatriciesCommands(void)
{
      iocshRegister(&readMatriciesFuncDef, readMatriciesCallFunc);
}
epicsExportRegistrar(gemRegisterReadMatriciesCommands);

