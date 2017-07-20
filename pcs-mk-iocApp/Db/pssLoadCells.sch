[schematic2]
uniq 20
[tools]
[detail]
w 4602 5083 100 0 n#1 egenSubF.egenSubF#166.VALK 4512 5072 4752 5072 4752 4992 4832 4992 ewaves.ewaves#172.SDIS
w 4610 5099 100 0 n#2 egenSubF.egenSubF#166.OUTJ 4512 5088 4768 5088 4768 5024 4832 5024 ewaves.ewaves#172.SLNK
w 5906 4939 100 0 n#3 hwin.hwin#133.in 5920 4928 5952 4928 5952 4800 5984 4800 eevents.eevents#130.INP
w 4786 5131 100 0 n#4 egenSubF.egenSubF#166.OUTI 4512 5120 5120 5120 5120 4768 5216 4768 eaos.eaos#123.SLNK
w 4082 5291 100 0 n#5 hwin.hwin#128.in 4000 5280 4224 5280 egenSubF.egenSubF#166.INPD
w 4082 5323 100 0 n#6 hwin.hwin#124.in 4000 5312 4224 5312 egenSubF.egenSubF#166.INPC
w 5986 4523 100 0 n#7 eevents.eevents#130.FLNK 6272 4800 6336 4800 6336 4512 5696 4512 5696 4000 5920 4000 ecalcs.ecalcs#156.SLNK
w 6002 4459 100 0 n#8 ecalcs.ecalcs#156.VAL 6208 4192 6240 4192 6240 4448 5824 4448 5824 4384 5920 4384 ecalcs.ecalcs#156.INPA
w 5924 4347 100 2 n#9 hwin.hwin#157.in 5920 4352 5920 4352 ecalcs.ecalcs#156.INPB
w 5914 4779 100 0 n#10 poll2event.poll2event#151.FLNK 5904 4768 5984 4768 eevents.eevents#130.SLNK
w 5538 4683 100 0 n#11 eaos.eaos#123.FLNK 5472 4800 5520 4800 5520 4672 5616 4672 poll2event.poll2event#151.SLNK
w 5514 4779 100 0 n#12 eaos.eaos#123.VAL 5472 4768 5616 4768 poll2event.poll2event#151.DOL
w 5202 5163 100 0 n#13 eaos.eaos#119.SLNK 5952 5152 4512 5152 egenSubF.egenSubF#166.OUTH
w 4842 3979 100 0 n#14 egenSub.egenSub#114.OUTF 4560 3968 5184 3968 eaos.eaos#115.SLNK
w 4130 3627 100 0 n#15 ewaves.ewaves#111.FLNK 4048 3616 4272 3616 egenSub.egenSub#114.SLNK
w 3736 3627 100 0 n#16 hwin.hwin#112.in 3728 3616 3792 3616 ewaves.ewaves#111.INP
w 5194 5419 100 0 n#17 egenSubF.egenSubF#166.OUTG 4512 5184 4960 5184 4960 5408 5488 5408 eaos.eaos#105.SLNK
w 4066 4683 100 0 n#18 ewaves.ewaves#94.FLNK 3968 4672 4224 4672 egenSubF.egenSubF#166.SLNK
w 3656 4683 100 0 n#19 hwin.hwin#95.in 3648 4672 3712 4672 ewaves.ewaves#94.INP
s 4704 4816 100 0 # loadcells overloaded
s 3744 5200 100 0 Asssume all are the same
s 3744 5232 100 0 Load Cell limits
s 4656 3936 100 0 Sum of lateral load cells
s 3344 4224 100 0 Including X-definers
s 3344 4288 200 0 Lateral Hydraulic Load Cell Array
s 3328 4832 200 0 Axial Hydraulic Load Cell Array
s 4272 3424 100 0 The psHydLoad subroutine reads the
s 4272 3392 100 0 HydLoadCells array directly, hence
s 4272 3360 100 0 there is no connection shown here.
s 4544 5360 100 0 axial sector 2 load
s 4544 5200 100 0 axial load
s 4544 5232 100 0 axial sector 6 load
s 4544 5264 100 0 axial sector 5 load
s 4544 5296 100 0 axial sector 4 load
s 4544 5328 100 0 axial sector 3 load
s 4544 5392 100 0 axial sector 1 load
s 6016 3424 100 0 pssLoadCells
s 5760 3408 100 0 John Maclean
s 5760 3360 100 0 RGO, Cambridge
s 6016 3360 100 0 Axial Hydraulic Input/Output
s 4288 4512 100 0 The psHydLoad subroutine reads the
s 4288 4480 100 0 HydLoadCells array directly, hence
s 4288 4448 100 0 there is no connection shown here.
s 4672 4320 100 0 +X Load
s 4672 4256 100 0 -X Load
s 4672 4192 100 0 +Y Load
s 4672 4128 100 0 -Y Load
s 4656 4000 100 0 Sum of Y load
s 4656 4064 100 0 Sum of X load
s 3936 5392 100 0 Sector warning load
s 3952 5344 100 0 sector alarm load
s 4704 4752 100 0 + 120 loadcelss
s 4704 4720 100 0 + 6 sectors
s 4720 4688 100 0 +1 overall
s 4704 4784 100 0 + # sectors overloaded
[cell use]
use bc200tr 3168 3144 -100 0 frame
xform 0 4848 4448
use ewaves 3792 3495 100 0 ewaves#111
xform 0 3920 3584
p 3799 3672 100 0 0 DESC:Hydraulic Load Cell values
p 3792 3488 80 0 1 DTYP:Global Variable
p 3792 3456 100 0 1 EGU:N
p 3920 3424 100 0 1 FTVL:DOUBLE
p 3792 3424 100 0 1 NELM:64
p 3920 3456 100 0 1 PREC:2
p 3920 3392 100 0 1 SCAN:1 second
p 3904 3664 100 256 -1 name:$(top)pss:latHydLoadCells
use ewaves 3712 4551 100 0 ewaves#94
xform 0 3840 4640
p 3719 4728 100 0 0 DESC:Hydraulic Load Cell values
p 3712 4544 80 0 1 DTYP:Global Variable
p 3712 4512 100 0 1 EGU:N
p 3840 4480 100 0 1 FTVL:DOUBLE
p 3712 4480 100 0 1 NELM:120
p 3840 4512 100 0 1 PREC:2
p 3840 4448 100 0 1 SCAN:1 second
p 3824 4720 100 256 -1 name:$(top)pss:AxHydLoadCells
use ewaves 4832 4935 100 0 ewaves#172
xform 0 4960 5024
p 4896 4880 100 0 1 FTVL:DOUBLE
p 4896 4848 100 0 1 NELM:129
p 4944 4928 100 1024 -1 name:$(top)pss:AxlOvrld
use egenSubF 4224 4583 100 0 egenSubF#166
xform 0 4368 5008
p 4352 5104 50 0 1 FTVJ:DOUBLE
p 4368 5072 50 0 1 FTVK:LONG
p 4320 4960 50 0 0 FTVL:DOUBLE
p 4224 4576 100 0 1 INAM:nullSub
p 4368 5088 50 0 1 NOVJ:129
p 4320 4976 50 0 0 NOVL:1
p 4384 4576 100 0 1 SNAM:pssAxHydLoad
p 4384 5424 100 1024 -1 name:$(top)pss:ps:AxHydLoad
p 4522 5194 50 3072 -1 pproc(OUTG):PP
p 4522 5162 50 3072 -1 pproc(OUTH):PP
p 4522 5130 50 3072 -1 pproc(OUTI):PP
p 4522 5098 50 3072 -1 pproc(OUTJ):PP
use hwin 3808 5239 100 0 hwin#128
xform 0 3904 5280
p 3904 5280 100 2048 -1 val(in):$(top)ANB120:HydLoadCell.HIHI
use hwin 3536 3575 100 0 hwin#112
xform 0 3632 3616
p 3429 3667 100 2048 -1 val(in):@*pLatHydLoadCells[1]
use hwin 3456 4631 100 0 hwin#95
xform 0 3552 4672
p 3400 4713 100 2048 -1 val(in):@*pAxHydLoadCells[1]
use hwin 3808 5271 100 0 hwin#124
xform 0 3904 5312
p 3904 5312 100 2048 -1 val(in):$(top)ANB120:HydLoadCell.HIGH
use hwin 5728 4887 100 0 hwin#133
xform 0 5824 4928
p 5824 4928 100 2048 -1 val(in):$(LCoverloadEvent)
use hwin 5728 4311 100 0 hwin#157
xform 0 5824 4352
p 5824 4352 100 2048 -1 val(in):1
use ecalcs 5920 3911 100 0 ecalcs#156
xform 0 6064 4176
p 6032 4160 100 0 -1 CALC:A+B
p 6032 3904 100 1024 -1 name:$(top)cmd:LCoverload
use poll2event 5616 4503 100 0 poll2event#151
xform 0 5760 4680
p 5664 4576 100 0 -1 set1:top $(top)pssHydLCO:
use eevents 5984 4679 100 0 eevents#130
xform 0 6128 4768
p 6096 4656 100 0 0 DISV:1
p 6128 4848 100 1024 1 name:$(top)LCoverloadevent
use eaos 5184 3879 100 0 eaos#115
xform 0 5312 3968
p 5071 4202 100 0 0 DTYP:Soft Channel
p 5248 3872 100 0 1 EGU:N
p 5296 4048 100 1024 -1 name:$(top)lateralLoad
use eaos 5488 5319 100 0 eaos#105
xform 0 5616 5408
p 5552 5312 100 0 1 EGU:N
p 5728 5184 100 0 1 HHSV:MAJOR
p 5552 5216 100 0 1 HIGH:64000
p 5552 5184 100 0 1 HIHI:225000
p 5728 5216 100 0 1 HSV:MINOR
p 5728 5280 100 0 1 LLSV:MAJOR
p 5552 5280 100 0 1 LOLO:0
p 5552 5248 100 0 1 LOW:24000
p 5728 5248 100 0 1 LSV:MINOR
p 5600 5488 100 1024 -1 name:$(top)axialLoad
use eaos 5952 5063 100 0 eaos#119
xform 0 6080 5152
p 6016 5056 100 0 1 EGU:
p 6192 4928 100 0 1 HHSV:MAJOR
p 6016 4960 100 0 1 HIGH:1
p 6016 4928 100 0 1 HIHI:2
p 6192 4960 100 0 1 HSV:MINOR
p 6192 5024 100 0 1 LLSV:NO_ALARM
p 6016 5024 100 0 1 LOLO:0
p 6016 4992 100 0 1 LOW:0
p 6192 4992 100 0 1 LSV:NO_ALARM
p 5696 5134 100 0 0 OMSL:supervisory
p 6064 5232 100 1024 -1 name:$(top)pssSectorOvld
use eaos 5216 4679 100 0 eaos#123
xform 0 5344 4768
p 5280 4672 100 0 1 EGU:
p 5456 4544 100 0 1 HHSV:MAJOR
p 5280 4576 100 0 1 HIGH:1
p 5280 4544 100 0 1 HIHI:2
p 5456 4576 100 0 1 HSV:MINOR
p 5456 4640 100 0 1 LLSV:NO_ALARM
p 5280 4640 100 0 1 LOLO:0
p 5280 4608 100 0 1 LOW:0
p 5456 4608 100 0 1 LSV:NO_ALARM
p 5280 4512 100 0 1 OMSL:closed_loop
p 5328 4848 100 1024 -1 name:$(top)pssHydLCOvld
use egenSub 4272 3527 100 0 egenSub#114
xform 0 4416 3952
p 4115 4267 100 0 0 DESC:Sector Load calculation
p 4272 3504 100 0 1 INAM:nullSub
p 4432 3504 100 0 1 SNAM:pssLatHydLoad
p 4416 4368 100 256 -1 name:$(top)pss:latHydLoad
p 4560 3978 75 0 -1 pproc(OUTF):PP
p 4560 3914 75 0 -1 pproc(OUTG):NPP
[comments]
