/********************************************************************
 *+
 * Module Name:
 *	pssSimulate.h
 *
 * Description:
 *	Information for pss simulation of M1.
 *
 *-
 *
 * $Log: pssSimulate.h,v $
 * Revision 1.3  2001/09/07 22:10:08  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:33  cjm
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
 * Revision 1.1.1.1  1998/07/16 00:36:16  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1  1997/03/03  09:42:27  jfm
 * First implementation of PSS
 *
 *
 ********************************************************************/

#ifndef INCpssSimulateH
#define INCpssSimulateH


#define PSS_VTP_ROWS   6
#define PSS_VTP_COLS   6
#define PSS_PTS_ROWS   6
#define PSS_PTS_COLS   6

/* Gobal variables */
extern Matrix	mVolToPosn; 	/* Matrix for converting volume */ 
				/* displacement to position  	*/

extern Matrix	mPosnToSens; 	/* Matrix for converting 	*/
				/* co-ordinate displacement to	*/
				/* sensor displacement  	*/

#endif

