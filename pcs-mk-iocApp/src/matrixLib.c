static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: matrixLib.c,v 1.3 2001/09/07 22:10:05 mbec Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	matrixLib.c
 *
 * Description:
 *	A library of matrix manipulation routines for doing the common
 *	sorts of things one wants to do with matrices - addition, 
 *	multiplication and scaling, and reading and writing from/to
 *	disk files.
 *
 *-
 *
 * $Log: matrixLib.c,v $
 * Revision 1.3  2001/09/07 22:10:05  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:21  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:51  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:17  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:07  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:17  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.6  1997/01/29  21:17:23  anj
 * Added matCopy function
 *
 * Revision 1.5  1997/01/27 18:11:20  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 * Revision 1.4  1996/10/22 15:56:42  anj
 * Some routine header comment changes.
 *
 * Revision 1.3  1996/10/10 16:25:22  anj
 * Incorporated most of the changes to add the Active Optics fast loop
 * processing and node-box I/O, including the SIMULATE command (some
 * changes not checked in yet).
 *
 * Revision 1.2  1996/09/18 18:30:38  anj
 * Changed matrix library to use double for the cells, as the EPICS
 * Analogue I/O records use doubles, not floats.
 *
 * Revision 1.1  1996/09/04 19:07:21  anj
 * Added new matrix manipulation library, a bit more general-purpose
 * than JFM's matxLib as it also works under Solaris. The semaphore
 * and initialised protection parts of JFS's library can be added
 * "on top" with a wrapper library, or should be built into the main
 * application code.
 *
 *
 ********************************************************************/

#include "matrixLib.h"

/** Standard include files **/
#include <epicsStdlib.h>
#include <epicsStdioRedirect.h>
#include <epicsExport.h>
#include <registryFunction.h>
#include <string.h>
#include <iocsh.h> 
#include <math.h>
#include <time.h>
#include <epicsPrint.h>
#include <ctype.h>

#include <epicsAssert.h>

/* Some constants we need in this module */

#define MAX_LINELENGTH 2048	/* Input buffer size for matFRead */

#define ENDDATA_TEXT "end"	/* File terminator for matrix files */
#define ENDDATA_LENGTH 3	/* strlen(ENDDATA_TEXT) */


/********************************************************************
 *+
 * Function name:
 *	matCreate
 *
 * Function:
 *	Create a new matrix of the given size
 *	allocating storage for both the matrix structure and its data.
 *
 * Invocation:
 *	mat = matCreate (rows, cols);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) rows  (int)    Number of rows
 *	(>) cols  (int)    Number of columns
 *
 * Function value:
 *	(<) mat  (Matrix)   Matrix pointer, NULL if memory allocation failed.
 * 
 * External functions:
 *	malloc  (stdlib)     Memory Allocation.
 *	calloc  (stdlib)     Memory Allocation.
 *
 *-
 */

Matrix matCreate(int rows, int cols){
    Matrix mat;
    
    assert(rows > 0);
    assert(cols > 0);
    
    mat = malloc(sizeof(struct matrix));
    if (mat == NULL) {
        return NULL;
    }
    
    MAT_ROWS(mat) = rows;
    MAT_COLS(mat) = cols;
    
    MAT_ADDR(mat) = calloc(rows * cols, sizeof(double));
    if (MAT_ADDR(mat) == NULL) {
        free(mat);
        return NULL;
    }
    
    return mat;
}

/********************************************************************
 *+
 * Function name:
 *	matDestroy
 *
 * Function:
 *	Release memory allocated for a matrix
 *	back to the system memory pool when no longer required.
 *	In general it's better to only free a matrix up when you're
 *	really sure you won't need it ever again.
 *
 * Invocation:
 *	matDestroy (mat);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) mat  (Matrix)    Matrix to deallocate
 *
 * External functions:
 *	free  (stdlib)    Memory deallocation.
 *
 * Prior requirements:
 *	Matrix must have been created using matCreate.
 *
 *-
 */

void matDestroy(Matrix mat){
    assert(mat != NULL);
    assert(MAT_ROWS(mat) > 0);
    assert(MAT_COLS(mat) > 0);
    
    /* 
     * In case anyone's still trying to use it, we kill off the old
     * contents of the structure completely before freeing it.
     */
    
    MAT_ROWS(mat) = 0;
    MAT_COLS(mat) = 0;
    
    free(MAT_ADDR(mat));
    MAT_ADDR(mat) = NULL;
    
    free(mat);
}

/********************************************************************
 *+
 * Function name:
 *	matFRead
 *
 * Function:
 *	Read values for a matrix from an open file
 *	formatted as a list of floating-point values. Each row must
 *	appear as a single line in the file, with colums delimited by
 *	commas, spaces or tabs.  The number of rows and columns must
 *	match the size of the matrix to be filled in.  The file may
 *	contain comment lines starting with '!' or '*' characters, and
 *	blank lines are also permitted.  The data must completely fill
 *	the matrix, and may be followed by EOF, or a line starting with
 *	the word "end" (which results in a non-zero status return, see
 *	table below).  This routine can be used to read more than one
 *	matrix from the same file by calling it once for each matrix.
 *
 * Invocation:
 *	status = matFRead (mat, pfile);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(!) mat    (Matrix)  Matrix to set
 *	(>) pfile  (FILE *)  Open file to get values from
 *
 * Function value:
 *	(<) status  (long)    Return status, one of:
 *		S_mat_OK        =>  0 = Ok, EOF received
 *		S_mat_endData   =>  Ok, "end" line received
 *		S_mat_badChar   =>  Numeric conversion failed
 *		S_mat_colOver   =>  Too many values on line
 *		S_mat_colUnder  =>  Too few values on line
 *		S_mat_rowOver   =>  Too many lines of data
 *		S_mat_rowUnder  =>  Too few lines of data
 * 
 * External functions:
 *	fgets    (stdio)    File read
 *	isspace  (ctype)    Whitespace test
 *	strcmp   (string)   String comparison
 *	strtod   (stdlib)   Number conversion
 *
 * Prior requirements:
 *	Matrix must have been created using matCreate.  File must be
 *	open for read, positioned at the start of the data and the data
 *	must have the correct format.
 *
 *-
 */

long matFRead(Matrix mat, FILE *pfile){
    char line[MAX_LINELENGTH];
    int row = 0;
    long status = S_mat_OK;
    
    assert(mat != NULL);
    assert(MAT_ADDR(mat) != NULL);
    assert(MAT_ROWS(mat) > 0);
    assert(MAT_COLS(mat) > 0);
    assert(pfile != NULL);
    
    /* Scan through the file, line by line */
    while (fgets(line, sizeof(line), pfile)) {
        int col = 0;
        char *scan = line;	/* Start at the beginning */
        
        /* Find the first non-blank */
        while (*scan != '\0' && isspace((int)*scan)) {
            scan++;
        }
        
        /* Ignore blank or comment lines */
        if (*scan == '\0' || *scan == '!' || *scan == '*') {
            continue;			/* Skip to read next line */
        }
        
        /* We should have a row of data here */
        while (*scan != '\n' && *scan != '\0') {
            char *next;
            
            /* Check for an end marker */
            if (strncmp(scan, ENDDATA_TEXT, ENDDATA_LENGTH) == 0) {
                status = S_mat_endData;
                break;
            }
            
            /* Try converting the next part of the line */
            MAT_CELL(mat, row, col) = strtod(scan, &next);
            if (next == scan) {
                /* Conversion didn't work for some reason */
                status = S_mat_badChar;
                break;
            }
            scan = next;
            
            /* Increment and check the column number */
            if (++col > MAT_COLS(mat)) {
                status = S_mat_colOver;
                break;
            }
            
            /* Discard any delimiters */
            while (*scan == ',' || isspace((int)*scan)) {
                scan++;
            }
        }
        
        /* Pass any errors out of the loop */
        if (status != S_mat_OK) {
            break;
        }

        /* We should have all the data for this row now */
        if (col < MAT_COLS(mat)) {
            status = S_mat_colUnder;
        }
        
        /* Carry on to the next line/row */
        if (++row > MAT_ROWS(mat)) {
            status = S_mat_rowOver;
            break;
        }
    } /* while (fgets(...)) */
    
    /* We should have all of the rows in now */
    if (row < MAT_ROWS(mat)) {
        status = S_mat_rowUnder;
    }
    
    return status;
}

/********************************************************************
 *+
 * Function name:
 *	matRead
 *
 * Function:
 *	Read values for a matrix from a named file
 *	formatted as a list of floating-point values. Each row must
 *	appear as a single line in the file, with colums delimited by
 *	commas, spaces or tabs.  The number of rows and columns must
 *	match the size of the matrix to be filled in.  The file may
 *	contain comment lines starting with '!' or '*' characters, and
 *	blank lines are also permitted.  The data must completely fill
 *	the matrix, and may be followed by EOF or the word "end" (note
 *	the S_mat_endData status is not returned from this routine).
 *	This routine can only be used to read the first matrix from a
 *	file.
 *
 * Invocation:
 *	status = matRead (mat, filename);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(!) mat       (Matrix)        Matrix to set
 *	(>) filename  (const char *)  Name of file to get values from
 *
 * Function value:
 *	(<) status  (long)    Return status, one of:
 *		S_mat_OK        =>  0 = Ok
 *		S_mat_openErr   =>  File not found
 *		S_mat_closeErr  =>  Problem closing file
 *		S_mat_badChar   =>  Numeric conversion failed
 *		S_mat_colOver   =>  Too many values on line
 *		S_mat_colUnder  =>  Too few values on line
 *		S_mat_rowOver   =>  Too many lines of data
 *		S_mat_rowUnder  =>  Too few lines of data
 * 
 * External functions:
 *	fopen    (stdio)    File handling
 *	fgets    (stdio)    File read
 *	fclose   (stdio)    File handling
 *	isspace  (ctype)    Whitespace test
 *	strcmp   (string)   String comparison
 *	strtod   (stdlib)   Number conversion
 *
 * Prior requirements:
 *	Matrix must have been created using matCreate.  File must exist,
 *	be readable and have the correct format.
 *
 *-
 */

long matRead(Matrix mat, const char *filename){
    FILE *pfile;
    long status = S_mat_OK;
    
    assert(mat != NULL);
    assert(MAT_ADDR(mat) != NULL);
    assert(MAT_ROWS(mat) > 0);
    assert(MAT_COLS(mat) > 0);
    assert(filename != NULL);
    assert(strlen(filename) > 0);
    
    /* Where's this data then */
    pfile = fopen(filename, "r");
    if (pfile == NULL) {
        return S_mat_openErr;
    }
    
    /* Get someone else to do the hard bit... */
    status = matFRead(mat, pfile);
    
    /* Presence of an "end" line is not an error */
    if (status == S_mat_endData) {
        status = S_mat_OK;
    }
    
    /* Close the input file */
    if (fclose(pfile) == EOF) {
        if (status == S_mat_OK) {	/* Don't over-ride earlier errors */
            status = S_mat_closeErr;
        }
    }
    
    return status;
}

/********************************************************************
 *+
 * Function name:
 *	matFWrite
 *
 * Function:
 *	Write matrix data to an open file
 *	which can be read in again using matRead.  The file must be open
 *	for writing and correctly positioned.  The matrix data written
 *	will be followed by an "end" marker, allowing the same file to be
 *	used for more than one matrix.
 *
 * Invocation:
 *	status = matFWrite (mat, pfile);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) mat    (const Matrix)  Matrix to get values from
 *	(>) pfile  (FILE *)        Name of file to write data to
 *
 * Function value:
 *	(<) status  (long)    Return status, one of:
 *		S_mat_OK        =>  0 = Ok
 *		S_mat_writeErr  =>  File problem writing data
 * 
 * External functions:
 *	fprintf  (stdio)    File output
 *	fputs    (stdio)    File output
 *
 * Prior requirements:
 *	Matrix must have been created using matCreate.
 *
 *-
 */

long matFWrite(const Matrix mat, FILE *pfile){
    int row;
    long status = S_mat_OK;
    
    assert(mat != NULL);
    assert(MAT_ADDR(mat) != NULL);
    assert(MAT_ROWS(mat) > 0);
    assert(MAT_COLS(mat) > 0);
    assert(pfile != NULL);
    
    /* This is easy; row by row */
    for (row = 0; row < MAT_ROWS(mat); row++) {
        int col;
        
        /* and cell by cell */
        for (col = 0; col < MAT_COLS(mat); col++) {
            fprintf(pfile, "%g ", MAT_CELL(mat, row, col));
        }
        
        /* Finish rows with a newline, and check for write errors */
        if (fputs("\n", pfile) == EOF) {
            status = S_mat_writeErr;
            break;
        }
    }
    
    /* Finish off with an "end" marker */
    if (fputs(ENDDATA_TEXT "\n", pfile) == EOF) {
        status = S_mat_writeErr;
    }
    
    return status;
}

/********************************************************************
 *+
 * Function name:
 *	matWrite
 *
 * Function:
 *	Write matrix data to a named file
 *	in a format which can be read in again using matRead.  The file
 *	will be over-written if it already exists, thus this routine can
 *	only be used to write a single matrix into a file.
 *
 * Invocation:
 *	status = matWrite (mat, filename);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) mat       (const Matrix)  Matrix to get values from
 *	(>) filename  (const char *)  Name of file to write data to
 *
 * Function value:
 *	(<) status  (long)    Return status, one of:
 *		S_mat_OK        =>  0 = Ok
 *		S_mat_openErr   =>  File could not be created/opened
 *		S_mat_writeErr  =>  File problem writing data
 *		S_mat_closeErr  =>  Problem closing file
 * 
 * External functions:
 *	fopen    (stdio)    File handling
 *	fprintf  (stdio)    File output
 *	fputs    (stdio)    File output
 *	fclose   (stdio)    File handling
 *
 * Prior requirements:
 *	Matrix must have been created using matCreate.
 *
 *-
 */

long matWrite(const Matrix mat, const char *filename){
    FILE *pfile;
    long status = S_mat_OK;
    
    assert(mat != NULL);
    assert(MAT_ADDR(mat) != NULL);
    assert(MAT_ROWS(mat) > 0);
    assert(MAT_COLS(mat) > 0);
    assert(filename != NULL);
    assert(strlen(filename) > 0);
    
    /* Start by creating & opening the file */
    pfile = fopen(filename, "w");
    if (pfile == NULL) {
        return S_mat_openErr;
    }
    
    /* Use the earlier routine to do the hard work */
    status = matFWrite(mat, pfile);
    
    /* Finish off */
    if (fclose(pfile) == EOF) {
        if (status == S_mat_OK) {	/* Don't over-ride earlier errors */
            status = S_mat_closeErr;
        }
    }
    
    return status;
}

/********************************************************************
 *+
 * Function name:
 *	matMultiply
 *
 * Function:
 *	Multiply two matrices
 *	together, placing the result in a third matrix which must be
 *	different to both multipler and multiplicand, although these
 *	may actually be the same matrix.
 *
 * Invocation:
 *	matMultiply (matA, matB, matProduct);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) matA        (const Matrix)  Multiplicand, LHS
 *	(>) matB        (const Matrix)  Multiplier, RHS
 *	(!) matProduct  (Matrix)        Result Matrix
 *
 * Prior requirements:
 *	All three matrices must be generated with matCreate.  The 
 *	matrix sizes must be conformal for the multiplication.
 *
 * Deficiencies:
 *	Not written for speed, this routine could to be optimised by
 *	converting the array references to pointer arithmetic, at the 
 *	expense of legibility/ease of understanding/maintainability.
 *
 *-
 */

void matMultiply(const Matrix matA, const Matrix matB, Matrix matProduct){
    int row, col, i;
    double sigma;	/* For the addition */
    
    assert(matA       != NULL);
    assert(matB       != NULL);
    assert(matProduct != NULL);
    assert(MAT_ADDR(matA)       != NULL);
    assert(MAT_ADDR(matB)       != NULL);
    assert(MAT_ADDR(matProduct) != NULL);
    assert(matProduct != matA);
    assert(matProduct != matB);
    assert(MAT_ROWS(matA) == MAT_ROWS(matProduct));
    assert(MAT_COLS(matB) == MAT_COLS(matProduct));
    assert(MAT_COLS(matA) == MAT_ROWS(matB));
    
    for (row=0; row < MAT_ROWS(matProduct); row++) {
        for (col = 0; col < MAT_COLS(matProduct); col++) {
            sigma = 0.0;
            for (i=0; i< MAT_COLS(matA); i++) {
                sigma += MAT_CELL(matA, row, i) * MAT_CELL(matB, i, col);
            }
            MAT_CELL(matProduct, row, col) = sigma;
        }
    }
}

/********************************************************************
 *+
 * Function name:
 *	matAdd
 *
 * Function:
 *	Add two matrices
 *	together, placing the result in a third.  In fact all three
 *	matrices could be references to the same matrix, or any
 *	combination.
 *
 * Invocation:
 *	matAdd (matA, matB, matSum);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) matA    (const Matrix)  Input Matrix
 *	(>) matB    (const Matrix)  Input Matrix
 *	(!) matSum  (Matrix)        Result Matrix
 *
 * Prior requirements:
 *	All three matrices must be generated with matCreate, and must
 *	be identically sized.
 *
 *-
 */

void matAdd(const Matrix matA, const Matrix matB, Matrix matSum){
    int numCells, i;
    double *cellA, *cellB, *cellSum;
    
    assert(matA   != NULL);
    assert(matB   != NULL);
    assert(matSum != NULL);
    assert(MAT_ADDR(matA)   != NULL);
    assert(MAT_ADDR(matB)   != NULL);
    assert(MAT_ADDR(matSum) != NULL);
    assert(MAT_ROWS(matSum) == MAT_ROWS(matA));
    assert(MAT_ROWS(matSum) == MAT_ROWS(matB));
    assert(MAT_COLS(matSum) == MAT_COLS(matA));
    assert(MAT_COLS(matSum) == MAT_COLS(matB));
    
    /* How much work is there to do */
    numCells = MAT_ROWS(matSum) * MAT_COLS(matSum);
    
    /* Start at the top left */
    cellA   = MAT_ADDR(matA);
    cellB   = MAT_ADDR(matB);
    cellSum = MAT_ADDR(matSum);
    
    for (i=0; i<numCells; i++) {
        *(cellSum++) = *(cellA++) + *(cellB++);
    }
}

/********************************************************************
 *+
 * Function name:
 *	matCopy
 *
 * Function:
 *	Copy matrix data
 *	from one matrix to a second one.  Copying a matrix to itself
 *	is permitted, but is not useful.
 *
 * Invocation:
 *	matCopy (matFrom, matTo);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) matFrom (const Matrix)  Source Matrix
 *	(!) matTo   (Matrix)        Destination Matrix
 *
 * Prior requirements:
 *	Both matrices must be generated with matCreate, and must
 *	be identically sized.
 *
 *-
 */

void matCopy(const Matrix matFrom, Matrix matTo){
    int numCells, i;
    double *cellFrom, *cellTo;
    
    assert(matFrom != NULL);
    assert(matTo   != NULL);
    assert(MAT_ADDR(matFrom) != NULL);
    assert(MAT_ADDR(matTo)   != NULL);
    assert(MAT_ROWS(matFrom) == MAT_ROWS(matTo));
    assert(MAT_COLS(matFrom) == MAT_COLS(matTo));
    
    /* How much work is there to do */
    numCells = MAT_ROWS(matFrom) * MAT_COLS(matFrom);
    
    /* Start at the top left */
    cellFrom = MAT_ADDR(matFrom);
    cellTo   = MAT_ADDR(matTo);
    
    for (i=0; i<numCells; i++) {
        *(cellTo++) = *(cellFrom++);
    }
}

/********************************************************************
 *+
 * Function name:
 *	matScale
 *
 * Function:
 *	Multiply a matrix by a constant factor
 *	placing the result in a second matrix.  The result matrix
 *	may actually be the same as the input matrix.
 *
 * Invocation:
 *	matScale (matIn, factor, matResult);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) matIn      (const Matrix)  Input Matrix
 *	(>) factor     (double)        Scale factor
 *	(!) matResult  (Matrix)        Result Matrix
 *
 * Prior requirements:
 *	Both matrices must be generated with matCreate, and must be
 *	identically sized.
 *
 *-
 */

void matScale(const Matrix matIn, double factor, Matrix matResult) {
    int numCells, i;
    double *pcellA, *pcellResult;
    
    assert(matIn     != NULL);
    assert(matResult != NULL);
    assert(MAT_ADDR(matIn)     != NULL);
    assert(MAT_ADDR(matResult) != NULL);
    assert(MAT_ROWS(matResult) == MAT_ROWS(matIn));
    assert(MAT_COLS(matResult) == MAT_COLS(matIn));
    
    /* How much work is there to do */
    numCells = MAT_ROWS(matResult) * MAT_COLS(matResult);
    
    /* Start at the top left */
    pcellA      = MAT_ADDR(matIn);
    pcellResult = MAT_ADDR(matResult);
    
    for (i=0; i<numCells; i++) {
        *(pcellResult++) = factor * *(pcellA++);
    }
}

/********************************************************************
 *+
 * Function name:
 *	matZero
 *
 * Function:
 *	Set all elements of a matrix to zero
 *
 * Invocation:
 *	matZero (mat);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(!) mat  (Matrix)        Matrix to be zeroed.
 *
 * Prior requirements:
 *	Matrix must be generated with matCreate.
 *
 *-
 */

void matZero(Matrix mat) {
    int numCells, i;
    double *pcell;
    
    assert(mat != NULL);
    assert(MAT_ADDR(mat) != NULL);
    
    /* How much work is there to do */
    numCells = MAT_ROWS(mat) * MAT_COLS(mat);
    
    /* Start at the top left */
    pcell = MAT_ADDR(mat);
    
    for (i=0; i<numCells; i++) {
        *(pcell++) = 0.0;
    }
}

/********************************************************************
 *+
 * Routine name:
 *	matCross
 *
 * Function:
 *	Calculate the cross-product of two matrices
 *	and put the result into a third matrix, which must be different 
 *	to the first two.  All three matrices must have three rows and 
 *	an identical number of columns.
 *
 * Method:
 *	For each column, the cross-product is calculated as:
 *		|a|   |d|   |b*f - c*e|
 *		|b| x |e| = |c*d - a*f|
 *		|c|   |f|   |a*e - b*d|
 *	(Algorithm courtesy Mrs P M Johnson, Sevenoaks School.)
 *
 * Invocation:
 *	matCross (matA, matB, matResult);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) matA    (const Matrix)  Input Matrix
 *	(>) matB    (const Matrix)  Input Matrix
 *	(!) matResult  (Matrix)     Result Matrix
 *
 * Prior requirements:
 *	All three matrices must be generated with matCreate, and must
 *	be sized correctly.
 *
 * Deficiencies:
 *	This method only works for 3-row matrices; I don't know how to
 *	generalise it for more than 3 dimensions, but for Gemini PCS I 
 *	only need it for this size anyway.
 *
 *	Not written for speed, this routine could to be optimised by
 *	converting the array references to pointer arithmetic, at the 
 *	expense of legibility/ease of understanding/maintainability.
 *
 *-
 */

void matCross(const Matrix matA, const Matrix matB, Matrix matResult) {
    int i;
    
    assert(matA      != NULL);
    assert(matB      != NULL);
    assert(matResult != NULL);
    assert(MAT_ADDR(matA)      != NULL);
    assert(MAT_ADDR(matB)      != NULL);
    assert(MAT_ADDR(matResult) != NULL);
    assert(MAT_ROWS(matA)      == 3);
    assert(MAT_ROWS(matB)      == 3);
    assert(MAT_ROWS(matResult) == 3);
    assert(MAT_COLS(matResult) == MAT_COLS(matA));
    assert(MAT_COLS(matResult) == MAT_COLS(matB));
    
    for (i = 0; i < MAT_COLS(matResult); i++) {
    	double a = MAT_CELL(matA, 0, i);
    	double b = MAT_CELL(matA, 1, i);
    	double c = MAT_CELL(matA, 2, i);
    	double d = MAT_CELL(matB, 0, i);
    	double e = MAT_CELL(matB, 1, i);
    	double f = MAT_CELL(matB, 2, i);
    	
    	MAT_CELL(matResult, 0, i) = b*f - c*e;
    	MAT_CELL(matResult, 1, i) = c*d - a*f;
    	MAT_CELL(matResult, 2, i) = a*e - b*d;
    }
}

/********************************************************************
 *+
 * Routine name:
 *	matVScale
 *
 * Function:
 *	Scale each column of a matrix 
 *	by a factor taken from a column matrix and place the result in 
 *	a third matrix.  The result matrix may be the same as the input 
 *	matrix.
 *
 *
 * Invocation:
 *	matVScale (matIn, matScale, matResult);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) matIn      (const Matrix)  Input Matrix
 *	(>) matScale   (const Matrix)  Scale factors (n x 1)
 *	(!) matResult  (Matrix)        Result Matrix
 *
 * Prior requirements:
 *	All three matrices must be generated with matCreate.  The input 
 *	and result matrices must be identically sized, and the scale 
 *	factor matrix must have one column or one row, and as many 
 *	cells as there are columns in the input & result matrices.
 *
 *-
 */

void matVScale(const Matrix matIn, const Matrix matScale, Matrix matResult) {
    int row, col;
    double *pIn, *pScale, *pResult;
    
    assert(matIn     != NULL);
    assert(matScale  != NULL);
    assert(matResult != NULL);
    assert(MAT_ADDR(matIn)     != NULL);
    assert(MAT_ADDR(matScale)  != NULL);
    assert(MAT_ADDR(matResult) != NULL);
    assert(MAT_ROWS(matResult) == MAT_ROWS(matIn));
    assert(MAT_COLS(matResult) == MAT_COLS(matIn));
    assert(MAT_ROWS(matScale) == 1 || MAT_COLS(matScale) == 1);
    assert(MAT_COLS(matResult) == MAT_ROWS(matScale) * MAT_COLS(matScale));
    
    /* Find the start positions */
    pIn = MAT_ADDR(matIn);
    pResult = MAT_ADDR(matResult);
    
    /* Repeat for each row */
    for (row = 0; row < MAT_ROWS(matResult); row++) {
    	pScale = MAT_ADDR(matScale);
    	
    	/* Now just go along the row */
    	for (col = 0; col < MAT_COLS(matResult); col++) {
    	    *pResult++ = (*pIn++) * (*pScale++);
    	}
    }
}

/********************************************************************
 *+
 * Function name:
 *	matPrint
 *
 * Function:
 *	Print matrix size and contents
 *	generally for debugging purposes.  Unlike the other routines in
 *	the library, this routine does not abort if the input matrix is
 *	not valid for some reason, but prints a reason for the problem.
 *
 * Invocation:
 *	matPrint (mat);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) mat  (const Matrix)  Matrix to print
 *
 * External functions:
 *	printf  (stdio)  Text output
 *
 * Prior requirements:
 *	Matrix must have been created using matCreate.
 *
 *-
 */

void matPrint(const Matrix mat){
    int row;
    
    if (mat == NULL) {
        puts("NULL Matrix pointer.");
        return;
    }
    
    if (MAT_ROWS(mat) <= 0 || MAT_COLS(mat) <= 0) {
        printf("Matrix size is illegal (%d by %d).\n", 
               MAT_ROWS(mat), MAT_COLS(mat));
        return;
    }
    
    if (MAT_ADDR(mat) == NULL) {
       puts("Matrix data pointer = NULL");
       return;
    }
    
    printf("Matrix is %d rows by %d columns:",
           MAT_ROWS(mat), MAT_COLS(mat));
    
    for (row = 0; row < MAT_ROWS(mat); row++) {
	int col;
        
        printf("\n%3d: ", row);
        
	for (col = 0; col < MAT_COLS(mat); col++) {
	    printf("%9g ", MAT_CELL(mat, row, col));
	}
    }
    
    puts("");
}
