/********************************************************************
 *+
 * Module Name:
 *	debugLib.h
 *
 * Description:
 *	definitions for debug message library.
 *
 *-
 *
 * $Log: debugLib.h,v $
 * Revision 1.3  2001/09/07 22:10:02  mbec
 * checking in 3.13
 *
 * Revision 1.1  1998/11/28 22:41:06  cjm
 * Moved to this subdirectory from src
 *
 * Revision 1.1.1.1  1998/07/16 01:24:50  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 01:10:16  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:46:01  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:21  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1  1997/03/03  09:39:00  jfm
 * CICS based debug routines
 *
 *
 ********************************************************************/

#ifndef INCdebugLibH
#define INCdebugLibH

/*
 * The debugLogMessage() function uses a ring buffer to help prevent messages
 * displayed on the console by logMsg() being overwritten. This constant
 * defines the number of messages in the ring buffer.
 */

#define MESSAGE_BUFFERS   40

/*
 * This constant defines the maximum message size. NOTE: This can be greater
 * than the EPICS maximum message size of MAX_STRING_SIZE, in which case
 * messages might be truncated before being written to the history log.
 */

#define MAX_MESSAGE_SIZE  80

/*
 * This constant is used by cicsLogLong, cicsLogFloat and cicsLogDouble
 * to determine the maximum length of the introductory message. This allows
 * (MAX_MESSAGE_SIZE - MAX_INTRO_SIZE) characters left for the actual value.
 * MAX_INTRO_STRING is used by cicsLogString.
 */

#define MAX_INTRO_SIZE    60
#define MAX_INTRO_STRING  50

/* define debugging levels */
#define DEBUG_NONE	0
#define DEBUG_MIN	1
#define DEBUG_FULL	2

void debugLogMessage ( const long debug, const char * message );
void debugLogLong ( const long debug, 
			   const char * string, 
			   const long value );
void debugLogFloat ( const long debug, const char * string, const float value );
void debugLogDouble ( const long debug, 
		      const char * string, 
		      const double value );
void debugLogString ( const long debug, const char * string1,
                     const char * string2 );
void debugSetDebug ( const long debug );
#endif
