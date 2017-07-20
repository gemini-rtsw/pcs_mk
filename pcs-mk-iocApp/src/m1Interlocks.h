/********************************************************************
 *+
 * Module Name:
 *	m1Interlocks.h
 *
 * Description:
 *	Interlock state variables, set by vxWorks Var records.
 *
 *-
 *
 * $Log: m1Interlocks.h,v $
 * Revision 1.3  2001/09/07 22:10:04  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:12  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:50  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:16  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:04  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:25  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1  1998/02/11 14:07:43  jfm
 * Interlock global variables put into this file to avoid circular refernces.
 *
# Revision 1.2  1996/09/04  08:18:31  anj
# Updated templates to fully support wflman and CVS.
#
 *
 ********************************************************************/

#ifndef INCm1InterlocksH
#define INCm1InterlocksH


extern long GISestop; 
extern long GISquake; 
extern long GISservice; 
extern long GISsurfHeat; 
extern long GISthermal; 
extern long GIStopple; 

#endif
