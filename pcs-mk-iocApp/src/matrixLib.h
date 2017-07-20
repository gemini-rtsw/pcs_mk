/********************************************************************
 *+
 * Module Name:
 *	matrixLib.h
 *
 * Description:
 *	Matrix library header file, based on matxLib by JFM.
 *
 *-
 *
 * $Log: matrixLib.h,v $
 * Revision 1.3  2001/09/07 22:10:05  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:22  cjm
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
 * Revision 1.5  1997/01/29  21:17:26  anj
 * Added matCopy function
 *
 * Revision 1.4  1997/01/27 18:11:21  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 * Revision 1.3  1996/10/10 16:25:23  anj
 * Incorporated most of the changes to add the Active Optics fast loop
 * processing and node-box I/O, including the SIMULATE command (some
 * changes not checked in yet).
 *
 * Revision 1.2  1996/09/18 18:30:40  anj
 * Changed matrix library to use double for the cells, as the EPICS
 * Analogue I/O records use doubles, not floats.
 *
 * Revision 1.1  1996/09/04 19:07:22  anj
 * Added new matrix manipulation library, a bit more general-purpose
 * than JFM's matxLib as it also works under Solaris. The semaphore
 * and initialised protection parts of JFS's library can be added
 * "on top" with a wrapper library, or should be built into the main
 * application code.
 *
 *
 ********************************************************************/

#ifndef INCmatrixLibH
#define INCmatrixLibH

#include <stdio.h>

/*
 * Some status return values
 */

#define M_mat (0 << 16)

#define S_mat_OK       0         /* Ok */
#define S_mat_openErr  (M_mat|1) /* File not found or creation failed*/
#define S_mat_badChar  (M_mat|2) /* Non-float character in file */
#define S_mat_colOver  (M_mat|3) /* Column overflow, file too big */
#define S_mat_colUnder (M_mat|4) /* Column underflow, file too small */
#define S_mat_rowOver  (M_mat|5) /* Row overflow, file too big */
#define S_mat_rowUnder (M_mat|6) /* Row underflow, file too small */
#define S_mat_closeErr (M_mat|7) /* Error occurred closing data file */
#define S_mat_writeErr (M_mat|8) /* Error occurred while writing data */
#define S_mat_endData  (M_mat|9) /* Should never occur, internal flag */


/* What is a Matrix? */

typedef struct matrix { /* Matrix is a pointer to a struct matrix */
    int nRows;           /* number of rows in matrix */
    int nCols;           /* number of columns in matrix */
    double *pcells;      /* pointer to matrix data */
} *Matrix;


/*
 * Macros to access fields of Matrix. Applications shouldn't access the
 * struct fields directly.
 */

#define MAT_ROWS(M) ((M)->nRows)
#define MAT_COLS(M) ((M)->nCols)
#define MAT_ADDR(M) ((M)->pcells)
#define MAT_CELL(M,R,C) (((M)->pcells)[((R) * (M)->nCols) + (C)])


/* Routines to manipulate matrices */

Matrix matCreate(int rows, int cols);
void matDestroy(Matrix mat);

long matFRead(Matrix mat, FILE *pfile);
long matRead(Matrix mat, const char *filename);
long matFWrite(const Matrix mat, FILE *pfile);
long matWrite(const Matrix mat, const char *filename);

void matCopy(const Matrix matFrom, Matrix matTo);
void matMultiply(const Matrix matA, const Matrix matB, Matrix matProduct);
void matAdd(const Matrix matA, const Matrix matB, Matrix matSum);
void matScale(const Matrix matIn, double factor, Matrix matResult);
void matZero(Matrix mat);
void matCross(const Matrix matA, const Matrix matB, Matrix matResult);
void matVScale(const Matrix matIn, const Matrix matScale, Matrix matResult);

void matPrint(Matrix mat);

#endif
