TOP=../..

include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

#=============================
# Build the IOC application

PROD_IOC = pcs-mk-ioc
# pcs-mk-ioc.dbd will be created and installed
DBD += pcs-mk-ioc.dbd

# pcs-mk-ioc.dbd will be made up from these files:
pcs-mk-ioc_DBD += base.dbd

# Include dbd files from all support modules:
#pcs-mk-ioc_DBD += xxx.dbd

# Add all the support libraries used by this IOC
# pcs-mk-ioc_LIBS += xxx
# pcs-mk-ioc_LIBS += seq pv seqDev

# pcs-mk-ioc_registerRecordDeviceDriver.cpp derives from pcs-mk-ioc.dbd
pcs-mk-ioc_SRCS += pcs-mk-ioc_registerRecordDeviceDriver.cpp

# Build the main IOC entry point on workstation OSs.
pcs-mk-ioc_SRCS_DEFAULT += pcs-mk-iocMain.cpp

# Finally link to the EPICS Base libraries
pcs-mk-ioc_LIBS += $(EPICS_BASE_IOC_LIBS)

#===========================

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

