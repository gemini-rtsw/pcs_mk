TOP=../..

include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

PROD_IOC_linux-x86_64 += addrConvert
PROD_IOC = $(PROD_IOC_$(T_A))

addrConvert_SRCS += addr_conv.c
addrConvert_SRCS += boxaddrs.c

#addr_conv_LIBS += $(EPICS_BASE_IOC_LIBS)

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE
