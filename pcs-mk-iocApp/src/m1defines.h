/********************************************************************
 *+
 * Module Name:
 *	$Id: m1defines.h,v 1.12 2013/11/15 02:39:13 gemvx Exp $
 *
 * Description:
 *	CPP #defines for m1commands & cmdPark
 *	These definitions were originally in m1commands.h
 *	The output from this file must be readable by snc.
 *
 * Author:	Andrew Johnson
 * Date:	23/2/98
 *
 *-
 *
 * $Log: m1defines.h,v $
 * Revision 1.12  2013/11/15 02:39:13  gemvx
 * Add code to center fine cylinders in the park/unpark path of the state machine.
 *
 * Revision 1.11  2013/11/05 21:58:28  gemvx
 * Add centering in park and unpark paths.
 *
 * Revision 1.10  2002/07/11 02:12:21  gemvx
 * *** empty log message ***
 *
 * Revision 1.9  2001/12/07 22:38:48  mbec
 * ZA too big interlock
 *
 * Revision 1.8  2001/09/07 22:10:05  mbec
 * checking in 3.13
 *
 * Revision 1.6  2001/09/04 19:44:32  mbec
 * removing old files
 *
 * Revision 1.5  2000/09/26 19:35:32  mbec
 * bring code up to date with the autofill command
 *
 * Revision 1.1  2000/09/26 02:51:02  mbec
 * V1-6-5 25 September 2000 - MBEC
 * 	renamed the new files so that they do not get compiled bu default
 * 	when running gmake.
 *
 * Revision 1.1  2000/09/26 00:54:52  mbec
 * cutting V1-6-4 release
 *
 * Revision 1.4  1999/05/21 00:53:55  jmaclean
 * Changed so that PARK command can be used at ZA < 0
 *
 * Revision 1.3  1999/05/12 03:16:11  jmaclean
 * Modified for re-implementation of PARK
 *
 * Revision 1.2  1999/03/12 19:39:50  jmaclean
 * APSS Seal demand source constants added
 *
 * Revision 1.1  1998/11/28 22:41:14  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:50  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:17  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:04  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:22  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.3  1998/06/04 09:22:07  jfm
 * Ranges of M1 movement for definition command now set in global variables by database records - jfm
 *
 * Revision 1.2  1998/03/21 11:53:49  jfm
 * Fixed CAD_BUSY and CAD_REJECT values whcih were wrong -- anj
 *
 * Revision 1.1  1998/03/03 15:50:15  jfm
 * Moved all #defines from m1commands.h to m1defines.h which is
 * #included by some .stpp programs -- anj
 *
 *
 *
 ********************************************************************/

#ifndef INCm1definesH
#define INCm1definesH


#ifndef CAD_ACCEPT
#define CAD_ACCEPT	0
#define CAD_REJECT	-1
#endif

#ifndef menuCarstatesBUSY
#define menuCarstatesBUSY	2
#endif

/*
 *	Symbolic constants
 */

/* Levels of Debugging */

#define DNONE 0
#define DMIN  1
#define DFULL 2

/* Number of bulktemp parameters */

#define BULK_PARAMS 4

/* Range of Bulk Mirror Temperature */

#define TLOWER -15.0
#define TUPPER  30.0

/* Range of surface temperature */

#define SURFACE_MIN -15.0
#define SURFACE_MAX 30.0

/* Range of Bulk mirror temperature offsets */

#define OFFSET_MIN -15.0
#define OFFSET_MAX 15.0

/* Range for Time of Day */

#define HOURS_MIN 0.0
#define HOURS_MAX 24.0


/* Parkable Zenith Angles - always positive in normal mode, slightly negative at zenith*/

#define POS_ZENITH_TOLERANCE  3.0
#define NEG_ZENITH_TOLERANCE -3.0


/* Zernike Coefficients - Allowed Range */

#define ZMIN      -100.0
#define ZMAX       100.0

/* Constants for the DEFINITION command */

#define M1RADIUS 4100 		/* M1 radius in mm */

#define DEF_PARAMS 6

/* Which offsets have been zeroed? (ZERODEMANDS) */

#define FIG  0
#define DEFN 1

/* Choices of Support System */

#define APSS    0
#define ACTIVE  1
#define PASSIVE 2

/* Parking */

#define PARK	0
#define UNPARK	1

/* Maximum frequency for Data Logging */

#define MAX_FREQ 1.0

/* Misc */

#define OFF 0
#define ON  1

#define CLOSED 0
#define OPEN   1

/* Number of Mirror Zones */

#define ZTHREE 0
#define ZSIX   1

/* Sources of elevation */

#define PCS 0
#define MCS 1



/* PSS raise/lower state machine definitions */
/* commands */
#define RAISE_LOWER_IDLE 0
#define RAISE_LOWER_RAISE 1
#define RAISE_LOWER_LOWER 2
#define RAISE_LOWER_FILL  3

/* status */
#define RAISE_LOWER_READY 0
#define RAISE_LOWER_BUSY 1
#define RAISE_LOWER_TIMEOUT 2
#define RAISE_LOWER_OVERLOAD 3
#define RAISE_LOWER_COARSE_POSITIONING 4
#define RAISE_LOWER_FINE_POSITIONING 5

/* PSS Volume Demand Source selectors */

#define PSS_POSITION	0	/* Normal opertioal mode, derived from postion */	
#define PSS_LOWER	1	/* Lower from Pre-park to parked */
#define PSS_RAISE	2	/* Raise from parked to clear support pads */
#define PSS_OUT		3	/* Minimum displacement of cylinders */
#define PSS_IN		4	/* Maximum displacement of cylinders */
#define PSS_SPARE_VOL	5	/* A spare set */

/* PSS Position Demand Source selectors */

#define PSS_DEFN_CMD	0	/* Normal operation, definition command */
#define PSS_NOP		1	/* Nominal Operating Position */
#define PSS_PREPARK	2	/* Ready to park, just above rest pads */
#define PSS_POSTPARK	3	/* Ready to go, just below NOP */
#define PSS_SPARE_POSN	4	/* A spare set */

/* PSS In Position		*/

#define PSS_INPOSITION	1

/* APSS Inflate/Deflate state machine definitions */
/* Commands */
#define APSS_CTRL_DEFLATE 	0
#define APSS_CTRL_INFLATE	1

/* Status definitions */
#define APSS_CTRL_DEFLATED 0
#define APSS_CTRL_INFLATED 1
#define APSS_CTRL_ERROR    2
#define APSS_CTRL_BUSY     3

/* APSS Demand Source selectors */

#define APSS_DEFLATE	0	/* Air-bag at atmospheric pressure */
#define APSS_SERVO	1	/* Normal output */
#define APSS_FREEZE	2	/* Demand frozen */
#define APSS_MANUAL	3	/* Manual input demand */

/* APSS Seal Demand Source selectors */

#define APSS_SEAL_DEFLATE	0	/* Air-bag at atmospheric pressure */
#define APSS_SEAL_INFLATE	1	/* Normal output */
#define APSS_SEAL_FREEZE	2	/* Demand frozen */
#define APSS_SEAL_MANUAL	3	/* Manual input demand */

/* aOS control state machine definitions */
#define AOS_OFF  	0
#define AOS_ON   	1
#define AOS_ERROR	2
#define AOS_BUSY  3

/* Park & supports command Allowed values */

#define ALLOW_NONE	0
#define ALLOW_PARK	2
#define ALLOW_UNPARK	1
#define ALLOW_BOTH	(ALLOW_PARK | ALLOW_UNPARK)

#define ALLOW_ON	1
#define ALLOW_OFF	2

/* Start Center Fine Proc */

#define CENTER_START_CENTER     1

/* retrieve CONF_FILES_DIR from CONFIG_SITE */
#define STRINGIFY(constant) #constant
#define MACRO_TO_STRING(macro) STRINGIFY(macro)
#define CONF_FILES_DIR MACRO_TO_STRING(CNFG_FILES)

#endif
