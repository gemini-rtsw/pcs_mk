/********************************************************************
 * Module Name
 *		gemLogMsg
 *
 * Description:
 *		provide logging facility through the EPICS ioclog
 *
 * 
 * Author: Matthieu Bec, Gemini Software
 *
 *
 ********************************************************************/


#include "errlog.h"
#include "gemLogMsg.h"
#include <epicsExport.h>
#include <epicsPrint.h>
#include <iocsh.h>

static int gemLogLevel=GEMLOG_INFO;		/* default to INFO level */

static char *GEMLOGSTR[]={
						"EMERG",
                 		"ALERT",
                 		"CRIT",
						"ERR",
						"WARNING",
						"NOTICE",
						"INFO",
						"DEBUG" };

/********************************************************************
 * gemLogMsg
 ********************************************************************/
int gemLogMsg(int level, const char *pFormat, ...) {
	va_list		pvar;
	
	if (level <= gemLogLevel) {
		va_start (pvar, pFormat);
		errlogPrintf("%s ",GEMLOGSTR[level]);
		return errlogVprintf(pFormat, pvar);
		}
	else return 0;
	}

/********************************************************************
 * gemSetLogLevel
 ********************************************************************/
void gemSetLogLevel(int level) {
	gemLogLevel = level;
	}
	
static const iocshArg gemSetLogLevelArg0 = {"level", iocshArgInt };

static const iocshArg *gemSetLogLevelArgs[] = { &gemSetLogLevelArg0 };

static const iocshFuncDef gemSetLogLevelFuncDef =
         {"gemSetLogLevel", 1, gemSetLogLevelArgs};

static void gemSetLogLevelCallFunc(const iocshArgBuf *args)
{
   gemSetLogLevel(args[0].ival);
}

static void gemRegisterSetLogLevelCommands(void)
{
      iocshRegister(&gemSetLogLevelFuncDef, gemSetLogLevelCallFunc);
}
epicsExportRegistrar(gemRegisterSetLogLevelCommands);
