static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: m1Interlocks.c,v 1.3 2001/09/07 22:10:04 mbec Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	interlocks.c
 *
 * Description:
 *	Interlock state variables, set by vxWorks Var records
 *	Variables are defined here as they are used by other modules.
 *
 *-
 *
 * $Log: m1Interlocks.c,v $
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
 * Revision 1.1  1998/02/11 14:07:42  jfm
 * Interlock global variables put into this file to avoid circular refernces.
 *
# Revision 1.3  1997/01/27  18:11:28  anj
# Added Flimits & mConvert, real matrix values, aos mods
#
 *
 ********************************************************************/

long GISestop;
long GISquake;
long GISservice;
long GISsurfHeat;
long GISthermal;
long GIStopple;

