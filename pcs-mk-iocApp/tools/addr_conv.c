/********************************************************************
 *+
 * Module Name:
 *	addr_conv.c
 *
 * Description:
 *	Routines used to post process EPICS short report files to 
 *	Calculate CAN addresses for node boxes. Strings detailing the 
 *	node box type and number together with the desired 
 *	message are extracted from the short report file and converted 
 * 	to strings that the CAN device support can recognise.
 *
 *-
 *
 * $Log: addr_conv.c,v $
 * Revision 1.3  2001/09/07 22:10:13  mbec
 * checking in 3.13
 *
 * Revision 1.1.1.1  1998/07/16 01:24:52  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:19  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:12  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:28  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.8  1997/10/17 15:31:21  jfm
 * Time out changed from 10 to 100 ms for slower bus speeds and heavier CPU usage
 *
 * Revision 1.7  1997/06/03  11:19:31  jfm
 * Timeout changed to 10 ms
 *
 * Revision 1.6  1997/02/26  13:19:33  jfm
 * Address within bus bug fixed.
 * common routines moved to boxAddrs.c
 *
 * Revision 1.5  1997/01/22  15:29:21  jfm
 * Now includes support for multiple CAN buses
 *
 *
 ********************************************************************/

/* addr_gen  */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "boxaddrs.h"
#include <unistd.h>

#define LINELEN 80
#define TIMEOUT "/100:"		/* timeout in mS */
#define BUSSTR "@can"		/* part of address string */

char bus(char *typeOfBox, int numberOfBox);
void assembleAddr(char *line, char *start, char *typeOfBox, int numberOfBox, int signalSize);


/********************************************************************
 *+
 * Routine name:
 *	main
 *
 * Function:
 *	Calculates CAN address for an input or output record
 *	Reads an EPICS short report file and substitutes a CAN address
 *	string for the descriptive string found in the .sr file.
 * 	The tables giving the mapping between descriptions and CAN 
 *	addresses are in the boxaddrs.c file.
 *
 * Invocation:
 *	addr_conv filename.sr
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) filename.sr  (char *)    filename of short report
 *
 * Function value:
 *	status  (int)    
 *		0  =>  Ok
 *		Non-zero => Error
 * 
 * External functions:
 *	bus  (boxaddrs)    returns the bus number for a given node box.
 *	busAddr (boxaddrs) returns the bus address of a given node.
 *
 * External variables:
 *	(>) boxTypes  (struct boxType)   Assigns an id map to a box type
 *
 * Prior requirements:
 *	id maps must exist.
 *
 * Deficiencies:
 *	Could be modified to take data from ascii files rather than 'C' 
 *	structures.
 *
 *-
 */
int main(int argc, char *argv[])
{

    FILE *srFile, *newFile;
    char lno[LINELEN];		/* original line */
    char *start, *msgType, *marker1, boxNoStr[5];
    int i, j, k;
    int boxNo, id, boxAddr;
    char inpFile[40];
    char outFile[40] = "../../../db/m1.db";

    printf("\nTranslating CAN addresses\n");

    if (argc != 2) {
	printf("Program requires filename of short report\n");
	exit(1);
    }
    if (access(outFile, F_OK) != -1) {
	printf("Output file already created %s\n", outFile);
        exit (0);
	}
    if ((srFile = fopen(argv[1], "r")) == NULL) {
	printf("Cannot open %s\n", argv[1]);
	exit(1);
    }
    if ((newFile = fopen("modified.sr", "w")) == NULL) {
	printf("Cannot open %s\n", argv[1]);
	exit(1);
    }
    strcpy(inpFile, argv[1]);
    while (!feof(srFile)) {
	/*
	 * get line from file 
	 */
	fgets(lno, LINELEN, srFile);
	/*
	 * If this is an INP or OUT field with a CAN address?
	 */
	if (((strncmp(lno, "    field(INP", 13) == 0) ||
	     (strncmp(lno, "    field(OUT", 13) == 0)) &&
	    ((start = strstr(lno, "CAN#")) != NULL)) {
	    
	    /*
	     * Look through the box types
	     */
	    for (i = 0; boxTypes[i].type != NULL; i++) {
		
		/*
		 * Is this a recognised box type?
		 */
		if (strstr(start, boxTypes[i].type)) {
		    
		    /*
		     * Check all the valid messages of this type
		     */
		    for (j = 0; boxTypes[i].map[j].msgNumber != EOMAP; j++) {
			
			/*
			 * Is this a recognised logical address?
			 */
			 
			msgType = strstr(start,boxTypes[i].map[j].logicalAddr);
			if (msgType) {
			    
			    /*
			     * Convert ascii box number to an integer
			     */
			    marker1 = start + strlen("CAN#")
				      + strlen(boxTypes[i].type);	
			    k = 0;
			    
			    /*
			     * copy ascii number part of the string to a
			     * temporary buffer before converting
			     */
			    while (*marker1 >= '0' && *marker1 <= '9') {
				boxNoStr[k++] = *marker1++;
			    }
			    /*
			     * terminate number string
			     */
			    boxNoStr[k++] = '\0';
			    boxNo = atoi(boxNoStr);
			    /* 
			     * convert box number to box address on it's
			     * particular CAN bus
			    */
			    boxAddr = busAddr(boxTypes[i].type, boxNo);
			    if( boxAddr == FAIL ) /* quit with error if */ 
                                return(-1);	/* box No not found   */
			    /*
			     * Generate the CAN ID from the message number 
                             * and box address
			     */
			    id = (boxTypes[i].map[j].msgNumber << 6) | boxAddr;

			    /* assemble address string for insertion 
			       into .sr file */
			    /* First erase logical address string from buffer */
			    memset(start, ' ', LINELEN - (start - lno));
			   
			    /* put bus string in "@canx" */
			    memcpy(start, BUSSTR, strlen(BUSSTR));
			    start = start + (char) strlen(BUSSTR);
			    *start++ = bus(boxTypes[i].type, boxNo);

			    /* put timeout value in */
			    memcpy(start, TIMEOUT, strlen(TIMEOUT));
			    start += strlen(TIMEOUT);
			    start += sprintf(start, "0x%x.0x%x 0x%lx\")\n",
					     id, boxTypes[i].map[j].offset,
					     boxTypes[i].map[j].parameter);

#ifdef DEBUG 
			    printf("type %s, boxNo %d, busAddress %f, msgNo %d, id %d, offset %d, parameter %x, line %s",
				   boxTypes[i].type,
				   boxNo, boxAddr, boxTypes[i].map[j].msgNumber,
				   id,
				   boxTypes[i].map[j].offset,
				   boxTypes[i].map[j].parameter,
				   lno);
#endif
			    break;
			}
		    }
		    break;
		}
	    }
	}
    	if (!feof(srFile)) 
	   fputs(lno, newFile);
	
    }
    fclose(srFile);
    fclose(newFile);
    rename("modified.sr",outFile);
    printf("addr_conv finished\n");
    return (0);
}


        
