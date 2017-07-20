/********************************************************************
 *+
 * Module Name:
 *	pssMotorControl.h
 *
 * Description:
 *	Definitions for PSS motor control routines.
 *
 *-
 *
 * $Log: pssMotorControl.h,v $
 * Revision 1.3  2001/09/07 22:10:07  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:29  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.2  1998/11/23 21:15:13  jmaclean
 * Automatic raise/lower added - jfm
 *
 * Revision 1.1.1.1  1998/07/16 01:24:51  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:18  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:09  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:25  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.2  1997/12/18 14:54:41  jfm
 * Axial select routine prevents processing of coarse motor records if there is no demand.
 *
 * Revision 1.1  1997/11/28 09:14:37  jfm
 * pssAxialSelect now includes 'absolute' demand selecton as well as delta.
 *
# Revision 1.2  1996/09/04  08:18:31  anj
# Updated templates to fully support wflman and CVS.
#
 *
 ********************************************************************/

#ifndef INCpssMotorControlH
#define INCpssMotorControlH


#define INCREMENTAL	0	/* Demand output mode switches */
#define FULL		1

#define PROC_NIETHER	0	/* tell the sequence record which */
#define PROC_FINE	1	/* motor to process */
#define PROC_COARSE	2
#define PROC_FINE_FIRST	3
#define PROC_COARSE_FIRST 6


#endif
