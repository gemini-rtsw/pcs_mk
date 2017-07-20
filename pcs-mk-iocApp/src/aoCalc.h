/********************************************************************
 *+
 * Module Name:
 *	aoCalc.h
 *
 * Description:
 *	Declarations for the Active Optics calculation routines.
 *
 *-
 *
 * $Log: aoCalc.h,v $
 * Revision 1.5  2001/09/07 22:10:00  mbec
 * checking in 3.13
 *
 * Revision 1.3  1999/01/21 01:56:33  jmaclean
 * Offset matrix added
 *
 * Revision 1.2  1999/01/11 20:13:01  jmaclean
 * sum of zernikes added
 *
 * Revision 1.1  1998/11/28 22:41:02  cjm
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
 * Revision 1.1.1.1  1998/07/16 00:36:18  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.3  1997/01/27  18:11:01  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 * Revision 1.2  1996/10/22 16:10:55  anj
 * Changed zenithAngle input to Degrees.
 * Net Force and Moment calculations are not correct, made some
 * changes (added mDirection, changed positions to 3D), but waiting
 * for the right maths.
 * Some comments fixed.
 *
 * Revision 1.1  1996/10/10 16:25:20  anj
 * Incorporated most of the changes to add the Active Optics fast loop
 * processing and node-box I/O, including the SIMULATE command (some
 * changes not checked in yet).
 *
 *
 ********************************************************************/

#ifndef INCaoCalcH
#define INCaoCalcH


/* Other headers this file depends on */
#include "matrixLib.h"
#include <alarm.h>


/* Definitions */

#define AO_NUM_ACTUATORS	120	/* Number of Axial Actuators */
#define AO_NUM_INNERRING	12	/* Actuators in inner ring */
#define AO_NUM_ZERNIKES		14	/* Number of Zernike coefficients */
#define AO_NUM_LUTPARAMS	8	/* Number of Columns in matrix B */

#define AO_MAX_REDUCTIONS	10	/* Max times to do Force Reduction */

#define AO_STAT_INITERR 	SOFT_ALARM	/* Initialisation failed */
#define AO_SEVR_INITERR 	MAJOR_ALARM	/* Alarm severity ditto */
#define AO_STAT_FORCECHK	HW_LIMIT_ALARM	/* Net force non-zero */
#define AO_SEVR_FORCECHK	MINOR_ALARM	/* Alarm severity ditto */
#define AO_STAT_MOMENTCHK	HW_LIMIT_ALARM	/* Net moment non-zero */
#define AO_SEVR_MOMENTCHK	MINOR_ALARM	/* Alarm severity ditto */

#define DEGREES_TO_RADIANS	0.01745329251994329576	/* atan(1)/45 */

/* Global variables */

extern double *pZernikes; 	/* 14 Zernike coefficients (increments) */
extern double *pZernikeSum; 	/* 14 Zernike coefficient sums*/
extern double *pFpwfs;		/* 120 Forces from PWFS integration */
extern double *pFreduced;	/* 120 Forces starting at [1] */

extern Matrix mC;		/* 120 x 8, LUT coefficients */
extern Matrix mR;		/* 120 x 120, Force reduction matrix */
extern Matrix mM;		/* 120 x 14, Force to generate Zernike modes */
extern Matrix mPosition;	/* 3 x 120, (x, y, z) of each actuator */
extern Matrix mDirection;	/* 3 x 120, (x, y, z) of each actuator */
extern Matrix mFlimits; 	/* 2 x 120, min & max actuator forces */
extern Matrix mOffset; 		/* 120 x 1, Offset forces */

#endif
