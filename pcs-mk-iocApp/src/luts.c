static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: luts.c,v 1.6 2001/09/07 22:10:03 mbec Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	luts.c
 *
 * Description:
 *	Look Up Table definitions and support routines.
 *
 *-
 *
 * $Log: luts.c,v $
 * Revision 1.6  2001/09/07 22:10:03  mbec
 * checking in 3.13
 *
 * Revision 1.4  2001/09/04 19:44:32  mbec
 * removing old files
 *
 * Revision 1.3  1999/12/13 21:45:35  jmaclean
 * Modified for ppc architecture. Included string.h
 *
 * Revision 1.2  1999/01/21 01:55:50  jmaclean
 * Offset matrix added
 *
 * Revision 1.1  1998/11/28 22:41:11  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:50  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:16  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:03  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:17  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.2  1997/03/03  09:34:54  jfm
 * Includes pss matrices
 *
 * Revision 1.1  1997/01/31  14:23:29  anj
 * Added LUT support files and read_lut command implementation.
 *
 *
 ********************************************************************/

/* Include files */
#include <string.h>
#include <epicsAssert.h>
#include "luts.h"
#include "aoCalc.h"
#include "pssControl.h"
#include "pssSensors.h"
#include "pssSimulate.h"

/* The LUTs listed: */

struct lut luts[] = {
    {"aoMatC",		lutMatrix, {&mC}},
    {"aoMatR",		lutMatrix, {&mR}}, 
    {"aoMatM",		lutMatrix, {&mM}}, 
    {"aoMatPosition",	lutMatrix, {&mPosition}}, 
    {"aoMatDirection", 	lutMatrix, {&mDirection}}, 
    {"aoMatFlimits", 	lutMatrix, {&mFlimits}},
    {"pssMatPosToVol",	lutMatrix, {&mPosnToVol}},
    {"pssMatSnsToPos",	lutMatrix, {&mSensToPosn}},
    {"pssMatSensorLUT",	lutMatrix, {&mSensorLUT}},
    {"pssMatVolToPos",	lutMatrix, {&mVolToPosn}},
    {"pssMatPosToSns",	lutMatrix, {&mPosnToSens}},
    {"aoMatOffset",	lutMatrix, {&mOffset}},
};


/* Count the entries */

const int nLuts = (sizeof luts) / (sizeof luts[0]); 


/********************************************************************
 *+
 * Routine name:
 *	lutIndex
 *
 * Function:
 *	Matches a given LUT identifier
 *	and returns the index of the matching entry, or -1 if not found.
 *
 * Invocation:
 *	index = lutIndex (match);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) match  (char *)    String to match
 *
 * Function value:
 *	index  (int)  Index number of matching string, or -1 if none.
 * 
 * External variables:
 *	(>) luts   (struct lut [])  Array of LUT descriptions
 *	(>) nLuts  (int)            Size of luts[] array
 *
 * External functions:
 *	strcmp  (string)  String comparison
 *
 *-
 */

int lutIndex(const char *match) {
    int index;
 
    assert(match != NULL);

    for (index = 0; index<nLuts; index++) {
        if (strcmp(luts[index].id, match) == 0) {
            return index;
        }
    }
  
    /* No match found */
    return -1;
}


/********************************************************************
 *+
 * Routine name:
 *	lutRead
 *
 * Function:
 *	Reads LUT data from a given file
 *	into temporary storage; if read is successful the temporary data
 *	is copied into the correct LUT.
 *
 * Invocation:
 *	status = lutRead (lutId, path);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) lutId  (int)    Index into luts array
 *
 * Function value:
 *	status  (long)    One of the values:
 *		0        =>  Ok
 *		-1       =>  Unknown LUT type
 *		S_mat_*  =>  Status values returned by matRead
 * 
 * External functions:
 *	matCreate   (matrixLib)    Create new matrix
 *	matRead     (matrixLib)    Read matrix from file
 *	matCopy     (matrixLib)    Copy matrix data
 *	matDestroy  (matrixLib)    Free up matrix storage
 *
 * External variables:
 *	(>) luts   (struct lut [])  Array of LUT descriptions
 *	(>) nLuts  (int)            Size of luts[] array
 *
 * Deficiencies:
 *	Only supports matrix LUTs at present.
 *
 *-
 */

long lutRead(int lutId, const char *path) {
    long status;
    
    assert(lutId >=0 && lutId < nLuts);
    
    switch (luts[lutId].type) {
    	case lutMatrix: {
    	    Matrix mInput, mLut;
    	
    	    mLut = *luts[lutId].val.matrix;
    	    mInput = matCreate(MAT_ROWS(mLut), MAT_COLS(mLut));
    	    if (mInput == NULL) {
    	    	status = -1;
    	    } else {
		status = matRead(mInput, path);
		if (status == S_mat_OK) {
		    matCopy(mInput, mLut);
		}
		matDestroy(mInput);
	    }
    	} break;
    	
    	default:
    	    status = -1;
    	    break;
    }
    
    return status;
}

