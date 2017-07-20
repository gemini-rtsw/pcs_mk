/********************************************************************
 *+
 * Module Name:
 *	luts.h
 *
 * Description:
 *	Look Up Table types and declarations.
 *
 *-
 *
 * $Log: luts.h,v $
 * Revision 1.3  2001/09/07 22:10:03  mbec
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
 * Revision 1.1.1.1  1998/07/16 00:36:20  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1  1997/01/31  14:23:32  anj
 * Added LUT support files and read_lut command implementation.
 *
 *
 ********************************************************************/

#ifndef INClutsH
#define INClutsH

#include "matrixLib.h"


/* Different types of LUT: */

enum lutType {
    lutUnknown,
    lutMatrix
};


/* What does a LUT look like? */

struct lut {
    char *id;
    enum lutType type;
    union {
	void *init;
	Matrix *matrix;
    } val;
};


/* Declarations in luts.c */

extern struct lut luts[];
extern const int nLuts; 


/* Support Routines in luts.c */

extern int lutIndex(const char *match);
extern long lutRead(int lutId, const char *path);

#endif

