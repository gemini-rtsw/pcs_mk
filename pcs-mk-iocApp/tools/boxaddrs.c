/********************************************************************
 *+
 * Module Name:
 *	boxaddrs.c
 *
 * Description:
 *	Data and routines for converting M1 Node box CANbus addresses.
 *
 *-
 *
 * $Log: boxaddrs.c,v $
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
 * Revision 1.1.1.1  1998/07/16 00:36:27  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.20  1998/06/04 09:38:10  jfm
 * Temperature fields for MCB modified - jfm
 *
 * Revision 1.19  1998/03/24 15:44:10  jfm
 * Additional MCB for lateral MC added.
 *
 * Revision 1.18  1998/01/22 08:11:09  jfm
 * Strain gauge messages renamed
 *
 * Revision 1.17  1997/12/12 11:52:21  jfm
 * ANB and MCB box statuses no lonfger returned on RTR
 *
 * Revision 1.16  1997/11/28 15:05:41  jfm
 * Solenoid valves for MCB changed again
 *
 * Revision 1.15  1997/11/25 09:12:16  jfm
 * Load cell message rate config message added
 * Braces put around array elements to prevent compilation warnings.
 *
 * Revision 1.14  1997/10/23 08:04:41  jfm
 * MCB status message rearanged for MCB v1.1
 *
 * Revision 1.13  1997/10/17 15:32:57  jfm
 * Last working version prior to changes to message rates and contents made in order to reduce CPU loading.
 *
 * Revision 1.12  1997/08/21  15:32:49  jfm
 * IDs for data busrt messages added
 * Changes requested by HMS re box/bus reallocation added
 *
 * Revision 1.11  1997/06/06  15:28:19  jfm
 * Strain gauge map modified
 *
 * Revision 1.10  1997/06/03  11:19:56  jfm
 * Bugs in LNB map fixed
 *
 * Revision 1.9  1997/05/22  09:40:10  jfm
 * Changes to ANB messages to incorporate binary output mode switching
 *
 * Revision 1.8  1997/02/26  13:19:37  jfm
 * Address within bus bug fixed.
 * common routines moved to boxAddrs.c
 *
 * Revision 1.7  1997/01/27  17:02:25  jfm
 * Modified ao signal names added
 *
 * Revision 1.6  1997/01/22  16:49:22  jfm
 * Special node box allocation updated again
 *
 * Revision 1.5  1997/01/22  15:42:30  jfm
 * Special node box allocation updated.
 *
 * Revision 1.4  1997/01/22  15:29:06  jfm
 * Now includes support for multiple CAN buses
 *
 * Revision 1.2  1996/09/05  14:52:46  jfm
 * Internal and plate temperatures for MCB added.
 *
 *
 ********************************************************************/


#include <string.h>
#include <stdio.h>

#include "boxaddrs.h"


/*********************************************************************
 * 
 * Routines for accessing data from maps
 *
 ********************************************************************/

/********************************************************************
 *+
 * Routine name:
 *	bus
 *
 * Function:
 *	Returns the bus number for the specified node box
 *	Looks up the bus number from a table in this module.
 *
 *
 * Invocation:
 *	busNumber = bus (typeOfBox, numberOfBox);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) typeOfBox  (char *)    Pointer to string giving box type
 *	(>) numberOfBox  (int)     Box number from mechanical scheme
 *	(<) busNumber  (char)      Bus number returned as an ASCII character 
 * 
 * Prior requirements:
 *	id maps mus exist.
 *
 * Deficiencies:
 *	Could be odified to work with ASCII files rather than structures.
 *
 *-
 */
char bus(char *typeOfBox, int numberOfBox)
{
    int i;
    int found;
    int busNo;

    found = FALSE;
    busNo = FAIL;

    for( i = 0; CANaddr[i].bus != EOMAP; i++ ) {
        if( CANaddr[i].boxNumber == numberOfBox ) {
            if( !strcmp( typeOfBox, CANaddr[i].type)) {
                found++;
                busNo = CANaddr[i].bus;
            }
        }
    }

    if( found == FALSE ) {
        printf("\nCAN Address translation ERROR: box %s%d bus allocation not found\n", typeOfBox, numberOfBox);
    }

    if( found > 1 ) {
        printf("\nCAN Address translation ERROR: box %s%d more than one bus allocation found\n", typeOfBox, numberOfBox);
    }

    if( found == 1 )   busNo += 48;   /* convert to the ascii code for busNo */   
    return( busNo); 
}


/********************************************************************
 *+
 * Routine name:
 *	busAddr
 *
 * Function:
 *	Returns the box address within its bus 
 *	Looks up the address in a table from this module.
 *
 * Invocation:
 *	busNumber = bus (typeOfBox, numberOfBox);
 *
 * Parameters: (">" input, "!" modified, "<" output)  
 *	(>) typeOfBox  (char *)    Pointer to string giving box type.
 *	(>) numberOfBox  (int)     Box number from mechanical scheme.
 *	(<) busAddr  	(int)      Address within bus. 
 * 
 * Prior requirements:
 *	id maps mus exist.
 *
 * Deficiencies:
 *	Could be odified to work with ASCII files rather than structures.
 *
 *-
 */
int busAddr(char *typeOfBox, int numberOfBox)
{
    int i;
    int found;
    int busAddress;

    found = FALSE;
    busAddress = FAIL;

    for( i = 0; CANaddr[i].bus != EOMAP; i++ ) {
        if( CANaddr[i].boxNumber == numberOfBox ) {
            if( !strcmp( typeOfBox, CANaddr[i].type)) {
                found++;
                busAddress = CANaddr[i].busAddr;
            }
        }
    }

    if( found == FALSE ) {
        printf("\nCAN Address translation ERROR: box %s%d bus allocation not found\n", typeOfBox, numberOfBox);
    }

    if( found > 1 ) {
        printf("\nCAN Address translation ERROR: box %s%d more than one bus allocation found\n", typeOfBox, numberOfBox);
    }
    
    return(busAddress);
}

/********************************************************************
 *+
 * Routine name:
 *	availableTypes
 *
 * Function:
 *	Prints a list of the available box types
 *	Prints the list of available box types from the 
 *	routine purpose as it will be used as a short heading, but you need
 *	to also finish the sentence on the next line. Try not to terminate
 *	the short purpose statement with a period (see wflman manual). The
 *	rest of this paragraph describes the routine purpose in more detail.
 *
 *
 * Invocation:
 *	availableTypes ();
 *
 * Function value:
 *	void
 * 
 * External variables:
 *	(>) boxTypes  (struct boxType)   Assigns an id map to a box type.
 *
 * Prior requirements:
 *	id maps must exist.
 *
 * Deficiencies:
 *	.
 *
 *-
 */
void availableTypes()
{
   int i;

   i = 0;
   printf("\nAvailable box types are\n");

   while( strcmp(boxTypes[i].type, "end" )) 
   {
      printf("\t%s\t- %s\n", boxTypes[i].type, boxTypes[i].desc);
      i++;
   }
   printf("\n");
}           

/* Axial node Box id Map*/
struct idMap anbMap[] =
{
   { "reboot",		     1,    0,    0x0}, 
   { "ResetBit",	     2,    0,    0x0}, 
   { "mode",                 2,    1,    0x0}, 
   { "AppStat_1",            13,   4,    0x0}, 
   { "AppStat_2",            13,   5,    0x0}, 
   { "AppStat_3",            13,   5,    0x4},    
   { "BusStat_1",	     3,    0,    0xff}, 
   { "BusStat_2",	     3,    1,    0xff},    
   { "BusStat_3",	     3,    2,    0xffff},    
   { "PnuDemand",            4,    0,    0x3fff},            /*Outputs */         
   { "BinOut1Mode",          5,    0,    0x0}, 
   { "BinOutput_1",          6,    0,    0xff}, 
   { "BinOutput_2",          7,    0,    0x0}, 
   { "PnuLoadCell",          9,    0,    0x3fff}, 
   { "HydLoadCell",          9,    2,    0x3fff},            /*Inputs */
   { "jocVoltage",           9,    4,    0x3fff},            /*Inputs */
   { "DAC",                  9,    6,    0x3fff},            /*Inputs */
   { "ExtTemp_1",            10,   0,    0x3fff}, 
   { "ExtDiffTemp",          10,   2,    0x3fff}, 
   { "IntAirTemp",           11,   0,    0x03ff}, 
   { "PlateTemp",            11,   2,    0x03ff}, 
   { "JocTemp",              11,   4,    0x03ff}, 
   { "SpareAi_1",            12,   0,    0x3fff}, 
   { "SpareAi_2",            12,   2,    0x3fff}, 
   { "JocPressure",          12,   4,    0x3fff}, 
   { "BinStatus_1",          13,   0,    0x0}, 
   { "BinStatus_2",          13,   1,    0x0}, 
   { "BinReadBk_1",          13,   2,    0x0}, 
   { "BinReadBk_2",          13,   3,    0x0}, 
   { "logSample",            14,   0,    0xffff}, 
   { "logDac",               14,   2,    0xffff}, 
   { "logLC",                14,   4,    0xffff}, 
   { "logLCFilt",            14,   6,    0xffff}, 
   { "logOnOff",             15,   0,    0x0}, 
   { "PropTerm",             16,   0,    0xffff},         
   { "IntegralTerm",         17,   0,    0xffff},         
   { "DerivTerm",            18,   0,    0xffff},         
   { "loopControl",          19,   0,    0x0},            /* PID loop ON/OFF */
   { "Pot1",                 20,   0,    0xffff},         /* Engineering messages */
   { "Pot2",                 21,   0,    0xffff},         /* Engineering messages */
   { "Pot3",                 22,   0,    0xffff},         /* Engineering messages */
   { "LCmsgRate",            24,   0,    0x0},            /* sets rate of msg 9   */
   { "versionNo",            25,   0,    0xffff},         /* byte0=maj,  byte1=min*/
   { "End of map",           EOMAP}
};

/* Master Cylinder Node id Map */
struct idMap mcnbMap[] = {
   { "reboot",		1,    0,    0x0},
   { "ResetBit",     	2,    0,    0x0},
   { "mode",       	2,    1,    0x0},	/* changed layout of this this  to corespond to
   						   message for MCB 1v1 and
   						   later */
   { "M1_moving",  	12,    2,    0x0},           /* M1  status byte */
   { "M2_moving",   	12,    3,    0x0},           /* M2  status byte */
   { "busOffCnt",	3,    0,    0xff},
   { "lastCANerror", 	3,    1,    0xff},   
   { "CANerrorTime", 	3,    2,    0xffff},   
   { "M1_motDmd",    	4,    0,    0x07fffffff},     /* 31 bits */    
   { "M2_motDmd",   	5,    0,    0x07fffffff},
   { "M1_solDmd",   	6,    0,    0x0},
   { "M2_solDmd",     	7,    0,    0x0},
   { "M1_motStop",    	8,    0,    0x0},
   { "M2_motStop",   	9,    0,    0x0},
   { "M1_encoder",   	10,   0,    0x07fffffff},          
   { "M1_dmdRbk",    	10,   4,    0x07fffffff},          
   { "M2_encoder",   	11,   0,    0x07fffffff},
   { "M2_dmdRbk",    	11,   4,    0x07fffffff},          
   { "M1_limitSw",   	12,   0,    0x0},
   { "M2_limitSw",   	12,   1,    0x0},
   { "M1_solStat",    	13,   0,    0x0},
   { "M2_solStat",   	13,   1,    0x0},
   { "M1_solRbk",     	13,   2,    0x0},
   { "M2_solRbk",     	13,   3,    0x0},
   { "Int_temp",     	13,   4,    0x03ff},        /* internal temperature */
   { "Plate_temp",   	13,   6,    0x03ff},        /* cooling plate temp   */
   { "M1_maxVelRbk",  	14,   0,    0xffff},        /* Engineering messages */
   { "M1_slopeRbk",   	14,   2,    0xffff},        /* Engineering messages */
   { "M1_limitRbk",    	14,   4,    0xffff},        /* Engineering messages */
   { "M1_encRatioRbk", 	14,   6,    0xffff},        /* Engineering messages */
   { "M2_maxVelRbk",  	15,   0,    0xffff},        /* Engineering messages */
   { "M2_slopeRbk",   	15,   2,    0xffff},        /* Engineering messages */
   { "M2_limitRbk",  	15,   4,    0xffff},        /* Engineering messages */
   { "M2_encRatioRbk", 	15,   6,    0xffff},        /* Engineering messages */
   { "M1_maxVel",    	16,   0,    0xffff},        /* Engineering messages */
   { "M1_slope",  	17,   0,    0xffff},        /* Engineering messages */
   { "M1_limit",    	18,   0,    0xffff},        /* Engineering messages */
   { "M1_encRatio",  	19,   0,    0xffff},        /* Engineering messages */
   { "M2_maxVel",     	20,   0,    0xffff},        /* Engineering messages */
   { "M2_slope",     	21,   0,    0xffff},        /* Engineering messages */
   { "M2_limit",     	22,   0,    0xffff},        /* Engineering messages */
   { "M2_encRatio",   	23,   0,    0xffff},        /* Engineering messages */
   { "versionNo",    	25,   0,    0xffff},        /* byte0=maj,  byte1=min*/
   { "End of map",   	EOMAP}
};

/* Lateral Node id Map */
struct idMap lnbMap[] =
{
   {"reboot",		    1,    0,    0x0},
   {"ResetBit",	            2,    0,    0x0},
   {"mode",                 2,    1,    0x0},
   {"AppStat_1",            2,    2,    0x0},
   {"AppStat_2",            2,    3,    0x0},
   {"busOffCnt",	    3,    0,    0xff},
   {"lastCANerror",         3,    1,    0xff},   
   {"CANerrorTime",         3,    2,    0xffff},   
   {"LC1",                  8,    0,    0x3fff},           /*Inputs */
   {"LC2",                  8,    2,    0x3fff},
   {"LC3",                  8,    4,    0x3fff},
   {"LC4",                  8,    6,    0x3fff},
   {"LC5",                  9,    0,    0x3fff},           /*Inputs */
   {"LC6",                  9,    2,    0x3fff},
   {"LC7",                  9,    4,    0x3fff},
   {"LC8",                  9,    6,    0x3fff},
   {"Int_temp",            10,    0,    0x3ff},
   {"Plate_temp",          10,    2,    0x3ff},
   {"versionNo",           25,    0,    0xffff},        /* byte0=maj,  byte1=min*/
   {"End of map",           EOMAP}
};

/* Strain Guage Node idMap */
struct idMap sgnbMap[] =
{
   {"reboot",		    1,    0,    0x0},
   {"ResetBit",	            2,    0,    0x0},
   {"mode",                 2,    1,    0x0},
   {"AppStat_1",            2,    2,    0x0},
   {"AppStat_2",            2,    3,    0x0},
   {"busOffCnt",	    3,    0,    0xff},
   {"lastCANerror",         3,    1,    0xff},   
   {"CANerrorTime",         3,    2,    0xffff},   
   {"Calibrate",            4,    0,    0x0},
   {"Int_temp",             7,    0,    0x3ff},
   {"Plate_temp",           7,    2,    0x3ff},
   {"SG1",                  8,    0,    0x3fff},           /*Inputs */
   {"SG2",                  8,    2,    0x3fff},
   {"SG3",                  8,    4,    0x3fff},
   {"SG4",                  9,    0,    0x3fff},           
   {"SG5",                  9,    2,    0x3fff},
   {"SG6",                  9,    4,    0x3fff},
   {"Sg1CalZero",          10,    0,    0x3fff},
   {"Sg1Cal+fsd",          10,    2,    0x3fff},
   {"Sg1Cal-fsd",          10,    4,    0x3fff},
   {"Sg2CalZero",          11,    0,    0x3fff},
   {"Sg2Cal+fsd",          11,    2,    0x3fff},
   {"Sg2Cal-fsd",          11,    4,    0x3fff},
   {"Sg3CalZero",          12,    0,    0x3fff},
   {"Sg3Cal+fsd",          12,    2,    0x3fff},
   {"Sg3Cal-fsd",          12,    4,    0x3fff},
   {"Sg4CalZero",          13,    0,    0x3fff},
   {"Sg4Cal+fsd",          13,    2,    0x3fff},
   {"Sg4Cal-fsd",          13,    4,    0x3fff},
   {"Sg5CalZero",          14,    0,    0x3fff},
   {"Sg5Cal+fsd",          14,    2,    0x3fff},
   {"Sg5Cal-fsd",          14,    4,    0x3fff},
   {"Sg6CalZero",          15,    0,    0x3fff},
   {"Sg6Cal+fsd",          15,    2,    0x3fff},
   {"Sg6Cal-fsd",          15,    4,    0x3fff},
   {"versionNo",           25,    0,    0xffff},        /* byte0=maj,  byte1=min*/
   {"End of map",          EOMAP}
};


/* Assign id maps defined above to box types. The strings used to 
   designate box types correspond to those used on the capfast diagrams */

struct boxType boxTypes[] =
{
   { "ANB",   anbMap,	"Axial support Node Box"},
   { "MCB",   mcnbMap,	"Master Cylinder Node Box"},
   { "LNB",   lnbMap,	"Lateral Node Box"},
   { "SGB",   sgnbMap,	"Strain Gauge Node Box"},
   { "PNB",   anbMap,	"Pneumatic Node Box (Special Axial)"},
   { "end"}      	
};


/* Assign CAN bus and addresses within that bus to box number */
/* e.g. box ANB130 may be on CAN bus 5 and box 10 on that bus */
struct CANaddress CANaddr[] =
{
/*	bus, address on bus,	box type,	box number */
	{ 1,	 1,		"ANB",		  1},	/* boxes on cable 1 */
	{ 1,	 2,		"ANB",		  2},
	{ 1,	 3,		"ANB",		 13},
	{ 1,	 4,		"ANB",		 14},
	{ 1,	 5,		"ANB",		 15},
	{ 1,	 6,		"ANB",		 31},
	{ 1,	 7,		"ANB",		 32},
	{ 1,	 8,		"ANB",		 33},
	{ 1,	 9,		"ANB",		 34},
	{ 1,	10,		"ANB",		 55},
	{ 1,	11,		"ANB",		 56},
	{ 1,	12,		"ANB",		 57},
	{ 1,	13,		"ANB",		 58},
	{ 1,	14,		"ANB",		 59},
	{ 1,	15,		"ANB",		 85},
	{ 1,	16,		"ANB",		 86},
	{ 1,	17,		"ANB",		 87},
	{ 1,	18,		"ANB",		 88},
	{ 1,	19,		"ANB",		 89},
	{ 1,	20,		"ANB",		 90},
	{ 1,	42,		"SGB",		 37},
	
	{ 6,	21,		"ANB",		 11},	/* boxes on cable 6 */
	{ 6,	22,		"ANB",		 12},
	{ 6,	23,		"ANB",		 28},
	{ 6,	24,		"ANB",		 29},
	{ 6,	25,		"ANB",		 30},
	{ 6,	26,		"ANB",		 51},
	{ 6,	27,		"ANB",		 52},
	{ 6,	28,		"ANB",		 53},
	{ 6,	29,		"ANB",		 54},
	{ 6,	30,		"ANB",		 80},
	{ 6,	31,		"ANB",		 81},
	{ 6,	32,		"ANB",		 82},
	{ 6,	33,		"ANB",		 83},
	{ 6,	34,		"ANB",		 84},
	{ 6,	35,		"ANB",		115},
	{ 6,	36,		"ANB",		116},
	{ 6,	37,		"ANB",		117},
	{ 6,	38,		"ANB",		118},
	{ 6,	39,		"ANB",		119},
	{ 6,	40,		"ANB",		120},
	{ 6,	41,		"SGB",		 40},

	{ 2,	 1,		"ANB",		  3},	/* boxes on cable 2 */
	{ 2,	 2,		"ANB",		  4},
	{ 2,	 3,		"ANB",		 16},
	{ 2,	 4,		"ANB",		 17},
	{ 2,	 5,		"ANB",		 18},
	{ 2,	 6,		"ANB",		 35},
	{ 2,	 7,		"ANB",		 36},
	{ 2,	 8,		"ANB",		 37},
	{ 2,	 9,		"ANB",		 38},
	{ 2,	10,		"ANB",		 60},
	{ 2,	11,		"ANB",		 61},
	{ 2,	12,		"ANB",		 62},
	{ 2,	13,		"ANB",		 63},
	{ 2,	14,		"ANB",		 64},
	{ 2,	15,		"ANB",		 91},
	{ 2,	16,		"ANB",		 92},
	{ 2,	17,		"ANB",		 93},
	{ 2,	18,		"ANB",		 94},
	{ 2,	19,		"ANB",		 95},
	{ 2,	20,		"ANB",		 96},
	{ 2,	41,		"PNB",		 41},
	
	{ 3,	21,		"ANB",		  5},	/* boxes on cable 3 */
	{ 3,	22,		"ANB",		  6},
	{ 3,	23,		"ANB",		 19},
	{ 3,	24,		"ANB",		 20},
	{ 3,	25,		"ANB",		 21},
	{ 3,	26,		"ANB",		 39},
	{ 3,	27,		"ANB",		 40},
	{ 3,	28,		"ANB",		 41},
	{ 3,	29,		"ANB",		 42},
	{ 3,	30,		"ANB",		 65},
	{ 3,	31,		"ANB",		 66},
	{ 3,	32,		"ANB",		 67},
	{ 3,	33,		"ANB",		 68},
	{ 3,	34,		"ANB",		 69},
	{ 3,	35,		"ANB",		 97},
	{ 3,	36,		"ANB",		 98},
	{ 3,	37,		"ANB",		 99},
	{ 3,	38,		"ANB",		100},
	{ 3,	39,		"ANB",		101},
	{ 3,	40,		"ANB",		102},
	{ 3,	42,		"SGB",		 38},
	
	{ 4,	 1,		"ANB",		  7},	/* boxes on cable 4 */
	{ 4,	 2,		"ANB",		  8},
	{ 4,	 3,		"ANB",		 22},
	{ 4,	 4,		"ANB",		 23},
	{ 4,	 5,		"ANB",		 24},
	{ 4,	 6,		"ANB",		 43},
	{ 4,	 7,		"ANB",		 44},
	{ 4,	 8,		"ANB",		 45},
	{ 4,	 9,		"ANB",		 46},
	{ 4,	10,		"ANB",		 70},
	{ 4,	11,		"ANB",		 71},
	{ 4,	12,		"ANB",		 72},
	{ 4,	13,		"ANB",		 73},
	{ 4,	14,		"ANB",		 74},
	{ 4,	15,		"ANB",		103},
	{ 4,	16,		"ANB",		104},
	{ 4,	17,		"ANB",		105},
	{ 4,	18,		"ANB",		106},
	{ 4,	19,		"ANB",		107},
	{ 4,	20,		"ANB",		108},
	{ 4,	41,		"SGB",		 39},	
	
	{ 5,	21,		"ANB",		  9},	/* boxes on cable 5 */
	{ 5,	22,		"ANB",		 10},
	{ 5,	23,		"ANB",		 25},
	{ 5,	24,		"ANB",		 26},
	{ 5,	25,		"ANB",		 27},
	{ 5,	26,		"ANB",		 47},
	{ 5,	27,		"ANB",		 48},
	{ 5,	28,		"ANB",		 49},
	{ 5,	29,		"ANB",		 50},
	{ 5,	30,		"ANB",		 75},
	{ 5,	31,		"ANB",		 76},
	{ 5,	32,		"ANB",		 77},
	{ 5,	33,		"ANB",		 78},
	{ 5,	34,		"ANB",		 79},
	{ 5,	35,		"ANB",		109},
	{ 5,	36,		"ANB",		110},
	{ 5,	37,		"ANB",		111},
	{ 5,	38,		"ANB",		112},
	{ 5,	39,		"ANB",		113},
	{ 5,	40,		"ANB",		114},

	{ 7,	 1,		"MCB",		  1},	/* boxes on cable 7 */
	{ 7,	 2,		"PNB",		  2},
	{ 7,	 3,		"LNB",		  3},
	{ 7,	 4,		"PNB",		  4},
	{ 7,	 5,		"MCB",		  5},
	{ 7,	 6,		"MCB",		  6},
	{ 7,	 7,		"PNB",		  7},
	{ 7,	 8,		"LNB",		  8},
	{ 7,	 9,		"PNB",		  9},
	{ 7,	10,		"MCB",		 10},
	{ 7,	11,		"LNB",		 11},
	{ 7,	12,		"PNB",		 12},
	{ 7,	13,		"   ",		 13},
	{ 7,	14,		"PNB",		 14},
	{ 7,	15,		"PNB",		 15},
	{ 7,	16,		"LNB",		 16},
	{ 7,	17,		"   ",		 17},
	{ 7,	18,		"PNB",		 18},
	
	{ 8,	19,		"PNB",		 19},	/* boxes on cable 8 */
	{ 8,	20,		"   ",		 20},
	{ 8,	21,		"LNB",		 21},
	{ 8,	22,		"PNB",		 22},
	{ 8,	23,		"   ",		 23},
	{ 8,	24,		"   ",		 24},
	{ 8,	25,		"PNB",		 25},
	{ 8,	26,		"LNB",		 26},
	{ 8,	27,		"MCB",		 27},
	{ 8,	28,		"PNB",		 28},
	{ 8,	29,		"LNB",		 29},
	{ 8,	30,		"PNB",		 30},
	{ 8,	31,		"MCB",		 31},
	{ 8,	32,		"MCB",		 32},
	{ 8,	33,		"PNB",		 33},
	{ 8,	34,		"LNB",		 34},
	{ 8,	35,		"MCB",		 35},
	{ 8,	36,		"MCB",		 36},
        {EOMAP}
} ;





