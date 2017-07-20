/********************************************************************
 *+
 * Module Name:
 *	pssSensors.h
 *
 * Description:
 *	Declarations for the Passive Support System Sensor processing 
 *	routines.
 *
 *-
 *
 * $Log: pssSensors.h,v $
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
 * Revision 1.2  1997/03/03  09:42:24  jfm
 * First implementation of PSS
 *
 * Revision 1.1  1996/11/19  10:17:37  jfm
 * Initial CVS version. Some deficiencies in LUT routine
 *
 *
 *
 ********************************************************************/

#ifndef INCpssSensorsH
#define INCpssSensorsH


/* Other headers this file depends on */
#include "matrixLib.h"
#include <alarm.h>


/* Definitions */

#define PSS_NUM_SENSORS		6	/* Number of composite position */
 					/* sensor readings */
#define PSS_NUM_POSITIONS	6	/* Numbr of position coordinate terms */
#define PSS_NUM_LUT_ZA_TERMS	90	/* Number of Zenith angle entries in */
					/* position correction LUT */
#define PSS_STP_ROWS		6	/* Number of Rows in sensor to */
					/* position conversion matrix */
#define PSS_STP_COLS		6	/* Number of Columns in sensor to */
					/* position conversion matrix */

#define PSS_STAT_INITERR 	SOFT_ALARM	/* Initialisation failed */
#define PSS_SEVR_INITERR 	MAJOR_ALARM	/* Alarm severity ditto */
#define PSS_STAT_FORCECHK	HW_LIMIT_ALARM	/* Net force non-zero */
#define PSS_SEVR_FORCECHK	MINOR_ALARM	/* Alarm severity ditto */
#define PSS_STAT_MOMENTCHK	HW_LIMIT_ALARM	/* Net moment non-zero */
#define PSS_SEVR_MOMENTCHK	MINOR_ALARM	/* Alarm severity ditto */

#define DEGREES_TO_RADIANS	0.01745329251994329576	/* atan(1)/45 */

/* Global variables */

extern Matrix	mSensToPosn;	/* Matrix holding conversion parameters */
extern Matrix	mSensorLUT;	/* Desired sensor values Vs Zenith angle */


#endif
