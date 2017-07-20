static struct {void *v; char *c;} rcsid = {&rcsid, 
    "$Id: mConvert.c,v 1.4 2001/09/07 22:10:05 mbec Exp $"};
/********************************************************************
 *+
 * Module Name:
 *	mConvert.c
 *
 * Description:
 *	Program to convert matrices as provided by Larry Stepp into 
 *	the matrix format used by the PCS prototype. Larry's files
 *	actually take two forms - for calculated matrices the file 
 *	is given by column, with each column explicitly numbered. 
 *	For the coordinates of the actuators there is extra data in 
 *	the file.  How long we will need this program is not certain.
 *
 *-
 *
 * $Log: mConvert.c,v $
 * Revision 1.4  2001/09/07 22:10:05  mbec
 * checking in 3.13
 *
 * Revision 1.2  2001/09/04 19:44:32  mbec
 * removing old files
 *
 * Revision 1.1  1998/11/28 22:41:15  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:50  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:17  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:04  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:21  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1  1997/01/27  18:11:07  anj
 * Added Flimits & mConvert, real matrix values, aos mods
 *
 *
 ********************************************************************/

/* The following needed for solaris getopt */
#define __EXTENSIONS__

#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <ctype.h>

#include "matrixLib.h"

#ifndef ERROR
#define ERROR -1
#define OK 0
#endif

#ifndef TRUE
#define TRUE 1
#define FALSE 0
#endif

#define MAX_LINELENGTH 2048
#define COLUMN_TEXT "column ="

int read_columns(Matrix mat) {
    char inputLine[MAX_LINELENGTH];
    int lineNumber = 0;
    int col = -1;
    int row = 0;
    
    while(fgets(inputLine, MAX_LINELENGTH, stdin) != NULL) {
    	char *scan = inputLine;
    	char *next;
    	
    	lineNumber++;
    	
    	/* Find first non-whitespace char */
    	while (isspace(*scan)) {
    	    scan++;
    	}
    	
    	/* Ignore blank lines */
    	if (*scan == '\0') {
    	    continue;
    	}
    	
    	/* Is it a new column header? */
    	if (strncmp(scan, COLUMN_TEXT, strlen(COLUMN_TEXT)) == 0) {
    	    scan += strlen(COLUMN_TEXT);
    	    col = strtol(scan, &next, 10) - 1;
    	    
    	    if (next == scan) {
    	    	/* conversion error */
    	    	fprintf(stderr, "Can't convert column number, line %d: %s\n", 
    	    		lineNumber, inputLine);
    	    	return ERROR;
    	    }
	    /* NB Ignore everything on line after column number */
    	    
    	    if (col < 0 || col >= MAT_COLS(mat)) {
    	    	/* illegal column number */
    	    	fprintf(stderr, "Column %d is outside matrix, line %d\n",
    	    		col, lineNumber);
    	    	return ERROR;
    	    }
    	    
    	    row = 0;
    	    continue;
    	}
    	
    	/* Must be cell data, check we know which column */
    	if (col < 0) {
    	    fprintf(stderr, "Column number not set, line %d\n",
    	    	    lineNumber);
    	    return ERROR;
    	}
    	
    	/* Scan the line for cell data */
    	while(*scan != '\0') {
    	    if (row < 0 || row >= MAT_ROWS(mat)) {
    	    	fprintf(stderr, "Row %d is outside matrix, line %d\n", row,lineNumber);
    	    	return ERROR;
    	    }
	    
    	    /* Legal cell address, convert it */
    	    MAT_CELL(mat, row, col) = strtod(scan, &next);
    	    if (next == scan) {
    	    	fprintf(stderr, "Number conversion failed, line %d: %s\n",
    	    		lineNumber, scan);
    	    	return ERROR;
    	    }
    	    
    	    /* Conversion Ok, get ready for the next cell */
    	    scan = next;
    	    row++;
    	    
    	    /* Skip trailing spaces */
    	    while (isspace(*scan)) {
    	    	scan++;
    	    }
    	}
    }
    
    return OK;
}

int main(int argc, char *argv[]) {
    extern char *optarg;
    extern int optind;
    int c, optErrors = 0;
    int nRows = 0;
    int nCols = 0;
    int merge = FALSE;
    Matrix mat;
    int status;
    
    while((c = getopt(argc, argv, "c:r:m")) != EOF) {
    	switch (c) {
    	    case 'c':
    	    	nCols = atoi(optarg);
    	    	if (nCols < 1) {
    	    	    optErrors++;
    	    	}
    	    	break;
    	    case 'r':
    	    	nRows = atoi(optarg);
    	    	if (nRows < 1) {
    	    	    optErrors++;
    	    	}
    	    	break;
    	    case 'm':
    	    	merge = TRUE;
    	    	break;
    	    case '?':
    	        optErrors++;
    	}
    }
    
    if (argc != optind + 2 || nRows == 0 || nCols == 0) {
    	optErrors++;
    }
    
    if (optErrors) {
    	fprintf(stderr, "usage: mConvert [-m] -r rows -c cols infile matrix\n");
    	exit(2);
    }
    
    if (strcmp(argv[optind], "-") != 0) {
    	if (freopen(argv[optind], "r", stdin) == NULL) {
    	    fprintf(stderr, "Unable to open input file %s\n", argv[optind]);
    	    exit(1);
    	}
    }
    
    mat = matCreate(nRows, nCols);
    if (mat == NULL) {
    	fprintf(stderr, "Unable to create %d by %d matrix\n", nCols, nRows);
    	exit(1);
    }
    
    if (merge && (status = matRead(mat, argv[optind + 1]))) {
    	fprintf(stderr, "matRead of %s failed\n", argv[optind + 1]);
    	exit(1);
    }
    
    if (read_columns(mat)) {
    	exit(1);
    }
    
    if (matWrite(mat, argv[optind + 1])) {
    	fprintf(stderr, "matWrite to %s failed\n", argv[optind + 1]);
    	exit(1);
    }
    
    return 0;
}
