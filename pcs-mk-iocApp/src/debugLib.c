/*
*   FILENAME
*   -------- 
*   debugLib.c
*
*   PURPOSE
*   -------
*   This file contains the source for all the library functions used by the
*   Core Instrument Control System
*
*
*   FUNCTION NAME(S)
*   ----------------
*   debugLogMessage    - Log a message.
*   debugLogLong       - Log a message together with a long value.
*   debugLogFloat      - Log a message together with a floating point value.
*   debugLogDouble     - Log a message together with a double value.
*   debugLogString     - Log a message together with a string value.
*   debugSetDebug      - Set new debug level
*
*   DEPENDENCIES
*   ------------
*
*   LIMITATIONS
*   ------------
*   debugLogLong, debugLogFloat, debugLogDouble and debugLogString are not very
*   flexible, and they would be better provided as a single generic function
*   a la C++. They are useful for simple messages, but for complex messages
*   is it better to build a message using sprintf() and pass this to
*   debugLogMessage().
*
*   The maximum EPICS string size (MAX_STRING_SIZE) is quite small, and
*   some messages might be truncated before being written to the "historyLog"
*   record.
*
*   The VxWorks logMsg() function returns before the message you have given
*   it has been displayed. On the one hand this means the function does not
*   delay real-time code. On the other hand this means that if logMsg() is
*   given a message buffer, that message buffer can be overwritten before
*   the message is displayed. The symptoms are some messages getting lost
*   while others are repeated. I have used a ring buffer in debugLogMessage()
*   as a means of alleviating the problem, but it will still happen if
*   there are sufficient messages to fill the ring buffer
*
*   AUTHOR
*   ------
*   Steven Beard  (smb@roe.ac.uk)
*
*   HISTORY
*   -------
*   04-Dec-1996: Original version with just cicsLogMessage,
*                cicsLogLong and cicsLogString, based on Michelle
*                logging library (which did not conform to the
*                Gemini SPS).                                        (smb)
*   16-Dec-1996: cicsLogFloat added.                                 (smb)
*   10-Jan-1997: cicsLogDouble added.                                (smb)
*   15-Jan-1997: A means of setting and testing the debug level
*                added. Fixed some syntax and formatting problems
*                noticed by Janet Tvedt.                             (smb)
*   16-Jan-1997: Functions renamed to conform to new Gemini SPS.     (smb)
*   23-Jan-1997: Removed the "static" storage class specifier on
*                the various message string buffers. This was
*                causing messages generated simultaneously by
*                different parallel processes to be overwritten.
*                Use MAX_STRING_SIZE instead of hard-wired size for
*                log message.                                        (smb)
*   27-Jan-1997: Modified cicsLogMessage to use a ring buffer of
*                messages to get around a deficiency of logMsg().    (smb)
*/
/* *INDENT-OFF* */
/*
 * $Log: debugLib.c,v $
 * Revision 1.3  2001/09/07 22:10:01  mbec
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
 * Revision 1.1.1.1  1998/07/16 00:46:00  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1.1.1  1998/07/16 00:36:20  ajf
 * Initial creation of the Gemini PCS Repository
 *
 * Revision 1.1  1997/03/03  09:38:59  jfm
 * CICS based debug routines
 *
 */
/* *INDENT-ON* */
#include <epicsStdlib.h>
#include <epicsStdioRedirect.h>
#include <epicsExport.h>
#include <registryFunction.h>
#include <string.h>
#include <iocsh.h> 
#include <math.h>
#include <time.h>
#include <epicsPrint.h>

#include  <math.h>
#include  <time.h>
#include  <string.h>

#include  <dbDefs.h>
#include  <dbCommon.h>
#include  <recSup.h>

#include  "debugLib.h"

/* Global Variables */

static long debugLevel = 1;     /* Current debugging level */
 /*                                0 = NOLOG
 *                                     No debugging or logging.
 *                                     Errors and warnings only.
 *                                 1 = NONE (default)
 *                                     Logging but no debugging.
 *                                     Errors and warnings, plus important
 *                                     log messages.
 *                                 2 = MIN
 *                                     Minimum debugging.
 *                                     Errors, warnings, log messages, plus
 *                                     supplemental information.
 *                                 3 = FULL
 *                                     Full debugging. All messages.
 */

/* ===================================================================== */


/*+
 *   Function name:
 *   debugLogMessage
 *
 *   Purpose:
 *   Log an informational message.
 *
 *   Purpose:
 *   This routine is called whenever the CICS software needs to output
 *   an informational message. By directing all messages through this
 *   routine it should be possible to redirect the messages easily,
 *   for example through the "historyLog" record monitored by the Data
 *   Handling System. For the moment the messages are passed to the
 *   EPICS "LogMsg" function.
 *
 *   Invocation:
 *   long debug;
 *   debugLogMessage( debug, "Message" );
 *
 *   Parameters in:
 *      < debug        long       Debug level associated with message.
 *                                0 means message is always logged.
 *                                1 is used for important log messages.
 *                                2 is used for supplemental messages.
 *                                3 is used for unimportant messages.
 *                                In general, messages are only logged
 *                                if debug <= debugLevel.
 *      < message     char*       Message to be logged.
 *
 *   Parameters out:
 *
 *   Return value:
 *      This is a void function. It has no status value.
 *
 *   Globals:
 *      External functions:
 *      debugLogMsg        VxWorks function for logging a message.
 *
 *      External variables:
 *      > debugLevel  long        Current debugging level.
 *                                0 = No debugging or logging.
 *                                    Errors and warnings only.
 *                                1 = Logging but no debugging.
 *                                    Errors and warnings, plus important
 *                                    log messages.
 *                                2 = Minimum debugging.
 *                                    Errors, warnings, log messages, plus
 *                                    supplemental information.
 *                                3 = Full debugging. All messages.
 *
 *   Requirements:
 *   It is assumed the current debug level has already been defined.
 *
 *   Limitations:
 *   This routine should not be used in very time-critical pieces of code
 *   where the time spent calling the routine and checking the debug level
 *   would be significant.
 *
 *   The "historyLog" record is not long enough to contain more than
 *   MAX_STRING_SIZE characters of the message, so history log messages
 *   might be truncated.
 *
 *   The VxWorks logMsg() function returns before the message you have given
 *   it has been displayed. On the one hand this means the function does not
 *   delay real-time code. On the other hand this means that if logMsg() is
 *   given a message buffer, that message buffer can be overwritten before
 *   the message is displayed. The symptoms are some messages getting lost
 *   while others are repeated. I have used a ring buffer in debugLogMessage()
 *   as a means of alleviating the problem, but it will still happen if
 *   there are sufficient messages to fill the ring buffer
 *
 *   Author:
 *   Steven Beard  (smb@roe.ac.uk)
 *
 *   History:
 *   03-Dec-1996: Original version.                                 (smb)
 *   15-Jan-1996: Added check on debugLevel.                        (smb)
 *   23-Jan-1997: static storage class removed from histMsg.
 *                Use MAX_STRING_SIZE to declare size of history
 *                log message.                                      (smb)
 *   27-Jan-1997: It was found that some messages delivered to
 *                logMsg() were getting lost, whereas others were.
 *                getting overwritten (see "LIMITATIONS" above. Ring
 *                buffer introduced into which pending messages can
 *                be queued.                                        (smb)
 *-
 */

void debugLogMessage ( const long debug, const char * message )
{
    void logMsg();                  /* External logMsg function */

    static char buffer[MESSAGE_BUFFERS][MAX_MESSAGE_SIZE];
                                    /* Ring buffer */

    static long next=0;             /* Index into ring buffer */

    char histMsg[MAX_STRING_SIZE];  /* Message to be written to history log */

/*
 * Only display the message if the debug value associated with it is less
 * than or equal to the current debug level.
 */

    if ( debug <= debugLevel )
    {

/* At this point the message can be written to the "historyLog" record.
 *  Using PvPut. This is still to be added.
 */

/* Copy that part of the message which can fit in the history log. */

      strncpy( histMsg, message, MAX_STRING_SIZE );

/* Copy the message to the history log */

/*
 * NOTE: THIS LINE IS COMMENTED OUT, AS IT HASN'T BEEN TESTED YET.
 *       CHANNEL ACCESS MAY NEED TO BE INITIALISED BEFORE CALLING THIS.
 *       THIS OPERATION MIGHT ALSO NEED A SEPARATE RING BUFFER???
 */

/*    status = ca_put( DBR_STRING, "debugsad:historyLog.VAL", histMsg );
 */

/* Copy the message to the next available location in the ring buffer. */

      strncpy(  buffer[next], message, MAX_MESSAGE_SIZE );

/* Give this location in the ring buffer to logMsg() */

      errlogPrintf( "%s\n", buffer[next] );

/*
 * Increment the ring buffer pointer, resetting it to the start if greater
 * than the buffer size.
 */

      if( ++next >= MESSAGE_BUFFERS ) next = 0;

    }
}

/* ===================================================================== */


/*+
 *   Function name:
 *   debugLogLong
 *
 *   Purpose:
 *   Log an informational message together with a "long" value.
 *
 *   Purpose:
 *   This routine is called whenever the CICS software needs to output
 *   an informational message followed by one "long" value. All output
 *   is routed through the "debugLogMessage" function - see the description
 *   of that function above.
 *
 *   Invocation:
 *   long debug;
 *   long value;
 *   debugLogLong( debug, "Value =", value );
 *
 *   Parameters in:
 *      < debug       long        Debug level associated with message.
 *                                For details see "debugLogMessage" above.
 *      < message     char*       Message to be logged.
 *      < value       long        Value to be logged
 *
 *   Parameters out:
 *
 *   Return value:
 *      This is a void function. It has no status value.
 *
 *   Globals:
 *      External functions:
 *      debugLogMessage   CICS function for logging a message.
 *
 *      External variables:
 *      > debugLevel  long        Current debugging level.
 *                                For details see "debugLogMessage" above.
 *
 *   Requirements:
 *   It is assumed the current debug level has already been defined.
 *
 *   Limitations:
 *
 *   Author:
 *   Steven Beard  (smb@roe.ac.uk)
 *
 *   History:
 *   03-Dec-1996: Original version.                               (smb)
 *   15-Jan-1997: Fixed some syntax and formatting problems
 *                noticed by Janet Tvedt.                         (smb)
 *   23-Jan-1997: static storage class removed from character
 *                strings.                                        (smb)
 *   27-Jan-1997: MAX_MESSAGE_SIZE and MAX_INTRO_SIZE
 *                parameterised.                                  (smb)
 *-
 */

void debugLogLong ( const long debug, const char * string, const long value )
{
    char intro[MAX_INTRO_SIZE];
    char message[MAX_MESSAGE_SIZE];

/* Ensure that the given introductory string is no more than MAX_INTRO_SIZE
 * characters long, thus allowing sufficient characters for the value before
 * the MAX_MESSAGE_SIZE character buffer is filled up.
 */

    strncpy( intro, string, MAX_INTRO_SIZE );

    sprintf( message, "%s %ld", intro, value );
    debugLogMessage( debug, message );

}


/* ===================================================================== */


/*+
 *   Function name:
 *   debugLogFloat
 *
 *   Purpose:
 *   Log an informational message together with a "float" value.
 *
 *   Purpose:
 *   This routine is called whenever the CICS software needs to output
 *   an informational message followed by one "float" value. All output
 *   is routed through the "debugLogMessage" function - see the description
 *   of that function above.
 *
 *   Invocation:
 *   long debug;
 *   float value;
 *   debugLogFloat( debug, "Value =", value );
 *
 *   Parameters in:
 *      > debug        long       Debug level associated with message.
 *                                For details see "debugLogMessage" above.
 *      > message     char*       Message to be logged.
 *      > value       float       Value to be logged
 * 
 *   Parameters out:
 *
 *   Return value:
 *      This is a void function. It has no status value.
 *
 *   Globals:
 *      External functions:
 *      debugLogMessage   CICS function for logging a message.
 *
 *      External variables:
 *      > debugLevel  long       Current debugging level.
 *                               For details see "debugLogMessage" above.
 *
 *   Requirements:
 *   It is assumed the current debug level has already been defined.
 *
 *   Limitations:
 *
 *   Author:
 *   Steven Beard  (smb@roe.ac.uk)
 *
 *   History:
 *   16-Dec-1996: Original version.                               (smb)
 *   15-Jan-1997: Fixed some syntax and formatting problems
 *                noticed by Janet Tvedt.                         (smb)
 *   23-Jan-1997: static storage class removed from character
 *                strings.                                        (smb)
 *   27-Jan-1997: MAX_MESSAGE_SIZE and MAX_INTRO_SIZE
 *                parameterised.                                  (smb)
 *-
 */

void debugLogFloat ( const long debug, const char * string, const float value )
{
    char intro[MAX_INTRO_SIZE];
    char message[MAX_MESSAGE_SIZE];

/* Ensure that the given introductory string is no more than MAX_INTRO_SIZE
 * characters long, thus allowing sufficient characters for the value before
 * the MAX_MESSAGE_SIZE character buffer is filled up.
 */

    strncpy( intro, string, MAX_INTRO_SIZE );

    sprintf( message, "%s %f", intro, value );
    debugLogMessage( debug, message );

}


/* ===================================================================== */

/*+
 *   Function name:
 *   debugLogDouble
 *
 *   Purpose:
 *   Log an informational message together with a "double" value.
 *
 *   Purpose:
 *   This routine is called whenever the CICS software needs to output
 *   an informational message followed by one "double" value. All output
 *   is routed through the "debugLogMessage" function - see the description
 *   of that function above.
 *
 *   Invocation:
 *   long debug;
 *   double value;
 *   debugLogDouble( debug, "Value =", value );
 *
 *   Parameters in:
 *      > debug        long       Debug level associated with message.
 *                                For details see "debugLogMessage" above.
 *      > message     char*       Message to be logged.
 *      > value       double      Value to be logged
 * 
 *   Parameters out:
 *
 *   Return value:
 *      This is a void function. It has no status value.
 *
 *   Globals:
 *      External functions:
 *      debugLogMessage   CICS function for debugLogging a message.
 *
 *      External variables:
 *      > debugLevel  long        Current debugging level.
 *                                For details see "debugLogMessage" above.
 *
 *   Requirements:
 *   It is assumed the current debug level has already been defined.
 *
 *   Limitations:
 *
 *   Author:
 *   Steven Beard  (smb@roe.ac.uk)
 *
 *   History:
 *   16-Dec-1996: Original version.                               (smb)
 *   15-Jan-1997: Fixed some syntax and formatting problems
 *                noticed by Janet Tvedt.                         (smb)
 *   23-Jan-1997: static storage class removed from character
 *                strings.                                        (smb)
 *   27-Jan-1997: MAX_MESSAGE_SIZE and MAX_INTRO_SIZE
 *                parameterised.                                  (smb)
 *-
 */

void debugLogDouble ( const long debug, const char * string, const double value )
{
    char intro[MAX_INTRO_SIZE];
    char message[MAX_MESSAGE_SIZE];

/* Ensure that the given introductory string is no more than MAX_INTRO_SIZE
 * characters long, thus allowing sufficient characters for the value before
 * the MAX_MESSAGE_SIZE character buffer is filled up.
 */

    strncpy( intro, string, MAX_INTRO_SIZE );

    sprintf( message, "%s %f", intro, value );
    debugLogMessage( debug, message );

}

/* ===================================================================== */


/*+
 *   Function name:
 *   debugLogString
 *
 *   Purpose:
 *   Log an informational message together with a "string" value.
 *
 *   Purpose:
 *   This routine is called whenever the CICS software needs to output
 *   an informational message followed by one "string" value. All output
 *   is routed through the "debugLogMessage" function - see the description
 *   of that function above.
 *
 *   Invocation:
 *   long debug;
 *   char *value;
 *   debugLogString( debug, "Value =", value );
 *
 *   Parameters in:
 *      > debug        long       Debug level associated with message.
 *                                For details see "debugLogMessage" above.
 *      > message     char*       Message to be logged.
 *      > value       char*       String to be logged
 * 
 *   Parameters out:
 *
 *   Return value:
 *      This is a void function. It has no status value.
 *
 *   Globals:
 *      External functions:
 *      debugLogMessage   CICS function for logging a message.
 *
 *      External variables:
 *      > debugLevel  long        Current debugging level.
 *                                For details see "debugLogMessage" above.
 *
 *   Requirements:
 *   It is assumed the current debug level has already been defined.
 *
 *
 *   Limitations:
 *
 *   Author:
 *   Steven Beard  (smb@roe.ac.uk)
 *
 *   History:
 *   03-Dec-1996: Original version.                               (smb)
 *   15-Jan-1997: Fixed some syntax and formatting problems
 *                noticed by Janet Tvedt.                         (smb)
 *   23-Jan-1997: static storage class removed from character
 *                strings.                                        (smb)
 *   27-Jan-1997: MAX_MESSAGE_SIZE and MAX_INTRO_STRING
 *                parameterised.                                  (smb)
 *-
 */

void debugLogString ( const long debug, const char * string1,
                     const char * string2 )
{
    char intro[MAX_INTRO_STRING];
    char message[MAX_MESSAGE_SIZE];

/* Ensure that the given introductory string is no more than MAX_INTRO_STRING
 * characters long, thus allowing sufficient characters for the value before
 * the MAX_MESSAGE_SIZE character buffer is filled up.
 */

    strncpy( intro, string1, MAX_INTRO_STRING );

    sprintf( message, "%s %s", intro, string2 );
    debugLogMessage( debug, message );

}


/* ===================================================================== */


/*+
 *   Function name:
 *   debugSetDebug
 *
 *   Purpose:
 *   Change the current debugging level.
 *
 *   Purpose:
 *   This routine is called whenever the CICS software needs to change the
 *   current debugging level.
 *
 *   Invocation:
 *   long debug;
 *   debugSetDebug( debug  );
 *
 *   Parameters in:
 *      < debug       long       New debugging level.
 *                               For details see "debugLogMessage" above.
 * 
 *   Parameters out:
 *
 *   Return value:
 *      This is a void function. It has no status value.
 *
 *   Globals:
 *      External functions:
 *
 *      External variables:
 *      < debugLevel  long        Current debugging level.
 *                                For details see "debugLogMessage" above.
 *
 *   Requirements:
 *
 *   Limitations:
 *
 *   Author:
 *   Steven Beard  (smb@roe.ac.uk)
 *
 *   History:
 *   14-Jan-1997: Original version.                  (smb)
 *-
 */

void debugSetDebug ( const long debug )
{

    debugLevel = debug;
}
