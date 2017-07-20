/********************************************************************
 *+
 * Module Name:
 *	pssControl.h
 *
 * Description:
 *	Declarations for the Passive Support System control routines.
 *
 *-
 *
 * $Log: pssControl.h,v $
 * Revision 1.3  2001/09/07 22:10:06  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:27  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.2  1998/11/23 21:15:10  jmaclean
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
 * Revision 1.1.1.1  1998/07/16 00:36:20  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.7  1998/01/22 08:08:20  jfm
 * Size of axial actuator constant changed.
 *
 * Revision 1.6  1997/12/18 14:52:49  jfm
 * Global variables for M1 position added.
 *
 * Revision 1.5  1997/12/12 11:40:31  jfm
 * Modification for easier use of PSS by PARK command.
 * Position demand sekect added
 *
 * Revision 1.4  1997/11/28 09:12:21  jfm
 * Changeablr volume demand sources added.
 *
 * Revision 1.3  1997/11/20 14:36:16  jfm
 * Lateral sector loads now calculated
 * X-Definer load cells excluded from calulation now!
 *
 * Revision 1.2  1997/06/03  11:21:18  jfm
 * Tempoary Lateral load cell processing added
 *
 * Revision 1.1  1997/03/03  09:42:16  jfm
 * First implementation of PSS
 *
 *
 ********************************************************************/

#ifndef INCpssControlH
#define INCpssControlH


/* Other headers this file depends on */
#include "matrixLib.h"
#include <alarm.h>


/* Definitions */

#define PSS_NUM_DMD_POSNS	6	/* Number of demanded position */
 					/* co-ordinates */
#define PSS_NUM_VOLUMES		9	/* Number of mater cylinder hydraulic */
 					/* volume terms */
#define PSS_PTV_ROWS		9	/* Number of Rows in sensor to */
					/* position conversion matrix */
#define PSS_PTV_COLS		6	/* Number of Columns in sensor to */
					/* position conversion matrix */

#define NR_AXIAL_SECTORS	6	/* number of axial sectors 	     */
#define NR_LC_PER_SECTOR	20	/* number of axial load cells/sector */
#define NR_AXIAL_HYD_ACTUATORS  121	/* total number of axial axtuators   */
					/* cell 0 not used		     */
#define NR_LATERAL_SECTORS	4	/* number of lateral 'sectors'       */
#define NR_LAT_LC_PER_SECTOR	15	/* number of lateral load cells/sector */
#define NR_LATERAL_LOAD_CELLS   65	/* total number of lateral load cells */
					/* inc X-definers. Cell 0 not used    */
#define PX_MY 0		/* Elements of lateral sector load array. +X -Y */
#define PX_PY 1		/* +X +Y */
#define MX_PY 2		/* -X +Y */
#define MX_MY 3		/* -X -Y */

#define PSS_STAT_INITERR 	SOFT_ALARM	/* Initialisation failed */
#define PSS_SEVR_INITERR 	MAJOR_ALARM	/* Alarm severity ditto */

#define VOLUME_SET  10	/* The number of elements in a volume demand array */
#define POSITION_SET 6	/* The number of elements in a position demand array */

#define WARNING_FLAG 1	/* Flags for LC and sector alarm levels */
#define ALARM_FLAG 2

extern Matrix  mPosnToVol;	/* Matrix holding conversion parameters */
extern Matrix  mAxHydLoadCells;	/* Matrix holding values of the 120 axial */
				/* 'hydraulic' load cells		  */
extern double  *pAxHydLoadCells;	/* Pointer to axial 'hydr' load cell matrix */


extern double  pssPosnTx;	/* Global that holds current Tx position */
extern double  pssPosnTy;	/* Global that holds current Ty position */
extern double  pssPosnTz;	/* Global that holds current Tz position */
extern double  pssPosnRx;	/* Global that holds current Rx position */
extern double  pssPosnRy;	/* Global that holds current Ry position */
extern double  pssPosnRz;	/* Global that holds current Rz position */

#endif
