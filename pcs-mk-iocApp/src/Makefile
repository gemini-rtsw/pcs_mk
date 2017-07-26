TOP=../..

include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

#=============================
# Build the IOC application

PROD_IOC_RTEMS = pcs-mk-ioc
# pcs-mk-ioc.dbd will be created and installed
DBD += pcs-mk-ioc.dbd

# pcs-mk-ioc.dbd will be made up from these files:
pcs-mk-ioc_DBD += base.dbd

# Include dbd files from all support modules:
#pcs-mk-ioc_DBD += xxx.dbd
pcs-mk-ioc_DBD += iocAdmin.dbd    
pcs-mk-ioc_DBD += devIocStats.dbd
pcs-mk-ioc_DBD += bancomm.dbd        
pcs-mk-ioc_DBD += geminiRecords.dbd        
pcs-mk-ioc_DBD += pvload.dbd   
pcs-mk-ioc_DBD += xy240.dbd
pcs-mk-ioc_DBD += devTip810.dbd
pcs-mk-ioc_DBD += drvIpac.dbd
pcs-mk-ioc_DBD += epidRecord.dbd
pcs-mk-ioc_DBD += stdSupport.dbd
pcs-mk-ioc_DBD += timelib.dbd
pcs-mk-ioc_DBD += slalib.dbd
pcs-mk-ioc_DBD += symb.dbd
pcs-mk-ioc_DBD += listAlarmRecords.dbd
pcs-mk-ioc_DBD += menuScan.dbd 
pcs-mk-ioc_DBD += pcs.dbd 

# Add all the support libraries used by this IOC
# pcs-mk-ioc_LIBS += xxx
# pcs-mk-ioc_LIBS += seq pv seqDev

# pcs-mk-ioc_registerRecordDeviceDriver.cpp derives from pcs-mk-ioc.dbd
pcs-mk-ioc_SRCS += pcs-mk-ioc_registerRecordDeviceDriver.cpp

# Build the main IOC entry point on workstation OSs.
pcs-mk-ioc_SRCS_DEFAULT += pcs-mk-iocMain.cpp

pcs-mk-ioc_SRCS += aoCalc.c
pcs-mk-ioc_SRCS += apssControl.c
pcs-mk-ioc_SRCS += debugLib.c
pcs-mk-ioc_SRCS += gemLogMsg.c
pcs-mk-ioc_SRCS += luts.c
pcs-mk-ioc_SRCS += m1commands.c
pcs-mk-ioc_SRCS += m1Interlocks.c
pcs-mk-ioc_SRCS += matrixLib.c
pcs-mk-ioc_SRCS += misc.c
pcs-mk-ioc_SRCS += pcssir.c
pcs-mk-ioc_SRCS += pssControl.c
pcs-mk-ioc_SRCS += pssMotorControl.c
pcs-mk-ioc_SRCS += pssSensors.c
pcs-mk-ioc_SRCS += pssSimulate.c
pcs-mk-ioc_SRCS += pcs.syms.cpp

INC += aoCalc.h
INC += debugLib.h
INC += gemLogMsg.h
INC += luts.h
INC += m1commands.h
INC += m1defines.h
INC += m1Interlocks.h
INC += matrixLib.h
INC += pssControl.h
INC += pssMotorControl.h
INC += pssSensors.h
INC += pssSimulate.h

LIBRARY_IOC += pcsSupport
pcsSupport_LIBS += seq pv
pcsSupport_LIBS += $(EPICS_BASE_IOC_LIBS)
pcsSupport_SRCS += aoControl.st
pcsSupport_SRCS += apssInfDef.st
pcsSupport_SRCS += cmdInit.st
pcsSupport_SRCS += cmdPark.st
pcsSupport_SRCS += cmdReadLut.st
pcsSupport_SRCS += pssOilFill.st
pcsSupport_SRCS += pssRaiseLower.st

# Add all the support libraries used by this IOC
# pcs-mk-ioc_LIBS += xxx
pcs-mk-ioc_LIBS += devIocStats        
pcs-mk-ioc_LIBS += bancomm
pcs-mk-ioc_LIBS += timelib
pcs-mk-ioc_LIBS += slalib
pcs-mk-ioc_LIBS += geminiRecords
pcs-mk-ioc_LIBS += pvload             
pcs-mk-ioc_LIBS += xy240             
pcs-mk-ioc_LIBS += std             
pcs-mk-ioc_LIBS += asyn            
pcs-mk-ioc_LIBS += Tip810
pcs-mk-ioc_LIBS += Ipac
pcs-mk-ioc_LIBS += Symb
pcs-mk-ioc_LIBS += listAlarmRecords

pcs-mk-ioc_LIBS += pcsSupport seq pv              

# Finally link to the EPICS Base libraries
pcs-mk-ioc_LIBS += $(EPICS_BASE_IOC_LIBS)

#===========================

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

