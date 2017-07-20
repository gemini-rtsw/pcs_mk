/********************************************************************
 *+
 * Module Name:
 *	boxaddrs.h
 *
 * Description:
 *	Definitions for CAN address post processing of short report files
 *      and routines for accessing them.
 *-
 *
 * $Log: boxaddrs.h,v $
 * Revision 1.3  2001/09/07 22:10:13  mbec
 * checking in 3.13
 *
 * Revision 1.1.1.1  1998/07/16 01:24:52  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:19  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:13  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:27  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.4  1997/02/26  13:19:38  jfm
 * Address within bus bug fixed.
 * common routines moved to boxAddrs.c
 *
 * Revision 1.3  1997/01/22  15:28:45  jfm
 * Now includes support for multiple CAN buses
 *
 *
 ********************************************************************/

#ifndef INCboxaddrsH
#define INCboxaddrsH

#ifndef FALSE
#define FALSE 0
#endif

#define EOMAP -1
#define FAIL  -1

/********************************************************************
 *
 *****************     Function prototypes     **********************
 *
 ********************************************************************/

char bus(char *typeOfBox, int numberOfBox);
int busAddr(char *typeOfBox, int numberOfBox);
void availableTypes();


/********************************************************************
 *
 *****************     Addressing data arrays     *******************
 *
 ********************************************************************/


/* PCS Node box message numbers are defined in an idMap. This defines the
   messages used within one box type e.g. axial M.C. types */

struct idMap {
    char logicalAddr[20]; /* text string to match in epics short report file */
    int  msgNumber;       /* message number is used for calculating can ID */
    char offset;          /* byte offset into can message (0 - 7) */
    unsigned long parameter;        /* Record specific parameter: */
};			  /* For analogue records this is max signal value */
			  /* For binary records this is bit# within the byte */
			  /* For multi bit binary records this is bit number */
			  /* of the LS bit within the byte */

/* Axial node Box id Map*/
extern struct idMap anbMap[];

/* Master Cylinder Node id Map */
extern struct idMap mcnbMap[];

/* Lateral Node id Map */
extern struct idMap lnbMap[];

/* Strain Guage Node idMap */
extern struct idMap sgnbMap[];


/* This structure is used to assign an id map type to a box type */

#ifndef NULL
#define NULL 0
#endif

struct boxType {
	char *type;		/* string for acronym denoting type */
	struct idMap *map;	/* map assocoated with this type */
        char desc[40];		/* Text description of type */
};

#endif

extern struct boxType boxTypes[];


/* This structure is used to allocated bus and addresses within that bus
   for a given box type and number */

struct CANaddress {
	int	bus;		/* CAN bus number */
	int	busAddr;	/* box address within bus */
	char	*type;		/* box type; axial, MC etc */
	int	boxNumber;	/* number of box in mechanical scheme */
};

extern struct CANaddress CANaddr[];

