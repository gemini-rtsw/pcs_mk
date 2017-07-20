static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: matrixTest.c,v 1.3 2001/09/07 22:10:05 mbec Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	matrixTest.c
 *
 * Description:
 *	A test program for matrixLib.
 *
 *-
 *
 * $Log: matrixTest.c,v $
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
 * Revision 1.1.1.1  1998/07/16 00:36:18  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.2  1997/01/27  18:11:23  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 * Revision 1.1  1996/09/04 19:07:24  anj
 * Added new matrix manipulation library, a bit more general-purpose
 * than JFM's matxLib as it also works under Solaris. The semaphore
 * and initialised protection parts of JFS's library can be added
 * "on top" with a wrapper library, or should be built into the main
 * application code.
 *
 *
 ********************************************************************/

#include <matrixLib.h>
#include <stdio.h>
#include <stdlib.h>

/********************************************************************
 *+
 * Function name:
 *	main
 *
 * Description:
 *	Test program for matrixLib
 *	.
 *
 * Invocation:
 *	% matrixTest
 *
 * External functions:
 *	function1  (library name)    What this called function does.
 *
 * Deficiencies:
 *	Any known problems with the function.
 *
 *-
 */

main() {
    long status;
    Matrix A, B, C;
    
    printf("Creating matrices A, B and C: ");
    A = matCreate(3, 2);
    if (A == NULL) {
	puts("matCreate returned NULL for A.");
	exit(1);
    }
    B = matCreate(3, 2);
    if (B == NULL) {
	puts("matCreate returned NULL for B.");
	exit(1);
    }
    C = matCreate(2, 2);
    if (C == NULL) {
	puts("matCreate returned NULL for C.");
	exit(1);
    }
    puts("ok");
    
    printf("Putting values in A: ");
    MAT_CELL(A, 0, 0) = 1.0;
    MAT_CELL(A, 0, 1) = 2.0;
    MAT_CELL(A, 1, 0) = 3.0;
    MAT_CELL(A, 1, 1) = 5.0;
    MAT_CELL(A, 2, 0) = 8.0;
    MAT_CELL(A, 2, 1) = 4.0;
    matPrint(A);
    
    printf("Writing A to file a.mat: ");
    status = matWrite(A, "a.mat");
    if (status) {
        printf("Write failed (%d)\n", status);
        exit(1);
    }
    puts("ok");
    
    printf("Scaling A by 0.5 into B: ");
    matScale(A, 0.5, B);
    matPrint(B);
    
    printf("Adding B to A: ");
    matAdd(A, B, A);
    matPrint(A);
    
    printf("Reading file a.mat to B: ");
    status = matRead(B, "a.mat");
    if (status) {
        printf("Read failed (%d)\n", status);
        exit(1);
    }
    matPrint(B);
    
    printf("Putting values into C: ");
    MAT_CELL(C, 0, 0) = 0.01;
    MAT_CELL(C, 0, 1) = 1.00;
    MAT_CELL(C, 1, 0) = 1.00;
    MAT_CELL(C, 1, 1) = 0.01;
    matPrint(C);
    
    printf("Multiplying B by C into A: ");
    matMultiply(B, C, A);
    matPrint(A);
    
    return 0;
}
