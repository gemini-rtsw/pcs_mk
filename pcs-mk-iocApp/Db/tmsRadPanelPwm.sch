[schematic2]
uniq 42
[tools]
[detail]
w 1440 4100 100 0 n#41 hwin.hwin#40.in 1440 4096 1488 4096 ecalcs.ecalcs#12.INPC
w 1440 4162 100 0 n#39 hwin.hwin#18.in 1440 4160 1488 4160 ecalcs.ecalcs#12.INPA
w 776 4002 100 0 n#35 ecalcs.ecalcs#34.VAL 768 4000 832 4000 832 4256 352 4256 352 4192 480 4192 ecalcs.ecalcs#34.INPA
w 1200 4130 100 0 n#35 junction 832 4000 960 4000 960 4128 1488 4128 ecalcs.ecalcs#12.INPB
w 432 4098 100 0 n#38 hwin.hwin#16.in 432 4096 480 4096 ecalcs.ecalcs#34.INPD
w 432 4130 100 0 n#37 hwin.hwin#17.in 432 4128 480 4128 ecalcs.ecalcs#34.INPC
w 432 4162 100 0 n#36 hwin.hwin#15.in 432 4160 480 4160 ecalcs.ecalcs#34.INPB
w 1720 3106 100 0 n#30 hwin.hwin#28.in 1728 3104 1760 3104 eaos.eaos#8.SDIS
w 1432 3746 100 0 n#27 hwin.hwin#26.in 1424 3744 1488 3744 ecalcs.ecalcs#12.SDIS
w 2200 3970 100 0 n#25 eaos.eaos#13.OUT 2192 3968 2256 3968 hwout.hwout#14.outp
w 1832 4002 100 0 n#24 ecalcs.ecalcs#12.FLNK 1776 4000 1936 4000 eaos.eaos#13.SLNK
w 2056 3106 100 0 n#11 eaos.eaos#8.OUT 2016 3104 2144 3104 hwout.hwout#10.outp
w 1502 3172 100 0 n#9 ecalcs.ecalcs#3.VAL 1280 3168 1760 3168 eaos.eaos#8.DOL
w 910 3426 100 0 n#7 hwin.hwin#6.in 896 3424 960 3424 960 3360 992 3360 ecalcs.ecalcs#3.INPA
w 430 4642 100 0 n#5 hwin.hwin#2.in 416 4640 480 4640 eais.eais#0.INP
w 670 3266 100 0 n#4 eaos.eaos#1.VAL 544 3264 832 3264 832 3328 992 3328 ecalcs.ecalcs#3.INPB
s 976 4080 100 0 by heater
s 960 4096 100 0 Max temp change produced
s 1904 3616 100 0 Sim = + 0.1 deg per scan at 100% heater dmd
s 2592 2560 100 0 File: tmsRadPanel
s 2368 2496 100 0 RGO Cambridge
s 2368 2544 100 0 John Maclean
s 2592 2496 100 0 Thermal Management System
[cell use]
use hwin 1560 3064 100 0 hwin#28
xform 0 1632 3104
p 1344 3102 100 0 -1 val(in):$(top)tms:enable
use hwin 1256 3704 100 0 hwin#26
xform 0 1328 3744
p 1072 3726 100 0 -1 val(in):$(top)simFull
use hwin 1272 4120 100 0 hwin#18
xform 0 1344 4160
p 1008 4142 100 0 -1 val(in):$(top)tms:chillerDmd
use hwin 264 4088 100 0 hwin#17
xform 0 336 4128
p -48 4110 100 0 -1 val(in):$(top)tms:rad$(panel)Dmd
use hwin 264 4056 100 0 hwin#16
xform 0 336 4096
p -64 4078 100 0 -1 val(in):$(top)tms:radHeatSimFactor
use hwin 264 4120 100 0 hwin#15
xform 0 336 4160
p -32 4142 100 0 -1 val(in):$(top)tms:radHeatSimFbk
use hwin 248 4600 100 0 hwin#2
xform 0 320 4640
p -80 4622 100 0 -1 val(in):$(top)ANB$(box):ExtTemp1
use hwin 728 3384 100 0 hwin#6
xform 0 800 3424
p 448 3406 100 0 -1 val(in):$(top)tms:radHeatDmd
use hwin 1272 4056 100 0 hwin#40
xform 0 1344 4096
p 1264 4094 100 0 -1 val(in):5
use ecalcs 1016 2888 100 0 ecalcs#3
xform 0 1136 3152
p 1008 2846 100 0 1 CALC:A*B/100
p 1104 2880 100 1024 1 name:$(top)tms:rad$(panel)CalcDmd
use ecalcs 1512 3688 100 0 ecalcs#12
xform 0 1632 3952
p 1520 3614 100 0 1 CALC:A+(B*C)
p 1520 3646 100 0 1 DISV:0
p 1520 3582 100 0 1 SCAN:10 second
p 1600 3680 100 1024 1 name:$(top)tms:rad$(panel)Sim
p 1456 4128 75 1280 -1 pproc(INPB):PP
use ecalcs 504 3720 100 0 ecalcs#34
xform 0 624 3984
p 480 3678 100 0 1 CALC:A*B+(1-A)*C*D
p 592 3712 100 1024 1 name:$(top)tms:rad$(panel)SimHeat
use hwout 2280 3928 100 0 hwout#14
xform 0 2352 3968
p 2464 3950 100 0 -1 val(outp):$(top)tms:rad$(panel)Temp.PROC
use hwout 2168 3064 100 0 hwout#10
xform 0 2240 3104
p 2352 3102 100 0 -1 val(outp):$(top)ANB$(box):binOut1 .PP
use eaos 1960 3912 100 0 eaos#13
xform 0 2064 4000
p 2048 3904 100 1024 1 name:$(top)tms:rad$(panel)SimProc
use eaos 1784 3048 100 0 eaos#8
xform 0 1888 3136
p 1824 2878 100 0 1 DISV:0
p 1824 3006 100 0 1 DRVH:100
p 1824 2974 100 0 1 DRVL:0
p 1824 2942 100 0 1 EGU:%
p 1824 2846 100 0 1 OMSL:closed_loop
p 1824 2910 100 0 1 SCAN:10 second
p 1872 3040 100 1024 1 name:$(top)tms:rad$(panel)Dmd
p 1728 3168 75 1280 -1 pproc(DOL):PP
p 2016 3104 75 768 -1 pproc(OUT):PP
use eaos 312 3176 100 0 eaos#1
xform 0 416 3264
p 352 3134 100 0 1 DRVH:100
p 352 3102 100 0 1 DRVL:0
p 352 3038 100 0 1 EGU:%
p 352 3070 100 0 1 PREC:0
p 400 3168 100 1024 1 name:$(top)tms:rad$(panel)Trim
use eais 504 4536 100 0 eais#0
xform 0 608 4608
p 496 4462 100 0 1 EGU:C
p 496 4430 100 0 1 PREC:2
p 496 4494 100 0 1 SCAN:10 second
p 496 4398 100 0 1 SIML:$(top)simFull .NPP .NMs
p 496 4366 100 0 1 SIOL:$(top)tms:rad$(panel)Sim .NPP .NMS
p 592 4528 100 1024 1 name:$(top)tms:rad$(panel)Temp
use bc200tr -224 2280 -100 0 frame
xform 0 1456 3584
[comments]
