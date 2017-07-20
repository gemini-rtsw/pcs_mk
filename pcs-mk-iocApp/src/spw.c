/*
 * SpawnWait
 *
 * A quick utility to run its arguments in a sub-task, waiting for
 * this task to complete before returning to the shell.
 *
 */

#include <vxWorks.h>
#include <usrLib.h>
#include <semLib.h>

struct spwInfo {
    int task;
    int value;
    SEM_ID finished;
    FUNCPTR func;
    int arg1;
};

static int callit(struct spwInfo *pinfo, int arg2, int arg3, 
    int arg4, int arg5, int arg6, int arg7, int arg8, int arg9) {
    
    pinfo->value = (pinfo->func)(pinfo->arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);

    semGive(pinfo->finished);
    return 0;
}

int spw(FUNCPTR func, int arg1, int arg2, int arg3, int arg4,
    int arg5, int arg6, int arg7, int arg8, int arg9) {
    
    struct spwInfo info;

    info.finished=semBCreate(SEM_Q_FIFO, SEM_EMPTY);
    if (info.finished == NULL) return ERROR;

    info.func = func;
    info.arg1 = arg1;

    info.task = sp(callit, (int) &info, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    if (info.task == ERROR) return ERROR;

    semTake(info.finished, WAIT_FOREVER);
    semDelete(info.finished);

    return info.value;
}
