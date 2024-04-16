TOP=../..
include $(TOP)/configure/CONFIG

#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE

# Search for .db files in $SYS_DB_PATHS, the list 
# of paths output by "convertGemRelease.pl dbPaths"
vpath %.db $(SYS_DB_PATHS)

#----------------------------------------------------
# Create and install (or just install) into <top>/db
# databases, templates, substitutions like this
# DB += xxx.db
DB += M1.db
DB += sadtop.db
DB += iocAdminRTEMS.db
DB += timeProbe.db

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE
$(COMMON_DIR)/%.db: %.db
	cp $< $@
	
install: 
	@if [ ! -f $(TOP)/db/m1.db ] ; then ../../../bin/linux-x86_64/addrConvert ../../../db/M1.db ; fi
	

.PHONY: install

clean::
	$(RM) *.dat *.bak
