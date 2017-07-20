/********************************************************************
 *+
 * Module Name:
 *	m1commands.h
 *
 * Description:
 *	Header file for m1commands.c.
 *	NB #defines may want to go into m1defines.h instead.
 *
 * Author:	Andy Foster
 * Date:	16/9/96
 *
 *-
 *
 * $Log: m1commands.h,v $
 * Revision 1.3  2001/09/07 22:10:05  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:13  cjm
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
 * Revision 1.1.1.1  1998/07/16 00:36:20  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.17  1998/03/21 11:51:35  jfm
 * Changed allowed variables to int's -- anj
 *
 * Revision 1.16  1998/03/03 15:50:14  jfm
 * Moved all #defines from m1commands.h to m1defines.h which is
 * #included by some .stpp programs -- anj
 *
 * Revision 1.15  1998/02/11 14:09:07  jfm
 * Interlock global variables removed from this file to avoid circular refernces.
 *
 * Revision 1.14  1998/01/30 17:21:54  jfm
 * Added interlock state variables and APSS demand state values.
 * -- anj
 *
 * Revision 1.13  1998/01/22 08:05:48  jfm
 * Demand checking in definition command improved
 *
 * Revision 1.12  1997/12/09 15:52:09  jfm
 * PSS Position and Volume source definitions modified.
 *
 * Revision 1.10  1997/12/09 10:36:35  anj
 * As reviewed on 8/12/97 by MF + JFM
 *
 * Revision 1.9  1997/12/05 12:03:48  anj
 * First pass at PARK/UNPARK subsystem implementation, not yet complete
 * but the overall structure of the state program and CAD interface is
 * there now.
 *
 * Revision 1.8  1997/08/21 15:12:17  jfm
 * Thermal management command modified to full spec
 *
 * Revision 1.7  1997/05/01  11:41:35  anj
 * Gem4 upgrade, and removing extraneous records around CADs.
 * Displays use Message Buttons to set CAD string parameters.
 *
 * Revision 1.6  1997/04/16 12:55:08  jfm
 * CAD_ACCEPT and CAD_REJECT removed for migration to Gem4
 *
 * Revision 1.5  1997/03/03  09:35:57  jfm
 * Includes cics based debug command
 *
 * Revision 1.4  1997/01/27  18:11:05  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 * Revision 1.3  1996/10/22 17:58:18  anj
 * Merged ajf's changes with my mods, added matrix data files,
 * put vxWorks variables device support back into build.
 *
 *
 ********************************************************************/

#ifndef INCm1commandsH
#define INCm1commandsH

#include "m1defines.h"

/* Park & Supports commands Allowed variables */

extern int apssAllowed;
extern int aosAllowed;
extern int pssAllowed;
extern int parkAllowed;


/*
 *	Function Prototypes
 */

int tblIndex(const char *table[], const char *match);
long check_numeric(char *);


#endif
