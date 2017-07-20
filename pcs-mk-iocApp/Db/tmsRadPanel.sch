[schematic2]
uniq 54
[tools]
[detail]
w 2424 3195 100 0 n#53 ebos.ebos#50.OUT 2432 3184 2464 3184 hwout.hwout#10.outp
w 2120 3259 100 0 n#52 ecalcs.ecalcs#42.VAL 2112 3248 2176 3248 ebos.ebos#50.DOL
w 2148 3243 100 0 n#51 ecalcs.ecalcs#42.FLNK 2112 3280 2144 3280 2144 3216 2176 3216 ebos.ebos#50.SLNK
w 1476 3123 100 0 n#46 ecalcs.ecalcs#44.VAL 1440 2848 1472 2848 1472 3408 1824 3408 ecalcs.ecalcs#42.INPB
w 1240 3115 100 0 n#46 ecalcs.ecalcs#44.INPA 1152 3040 1056 3040 1056 3104 1472 3104 junction
w 1096 2699 100 0 n#48 hwin.hwin#47.in 1088 2688 1152 2688 ecalcs.ecalcs#44.INPL
w 1448 3451 100 0 n#43 ecalcs.ecalcs#3.VAL 992 3264 1120 3264 1120 3440 1824 3440 ecalcs.ecalcs#42.INPA
w 1440 4100 100 0 n#41 hwin.hwin#40.in 1440 4096 1488 4096 ecalcs.ecalcs#12.INPC
w 1440 4162 100 0 n#39 hwin.hwin#18.in 1440 4160 1488 4160 ecalcs.ecalcs#12.INPA
w 1200 4130 100 0 n#35 junction 832 4000 960 4000 960 4128 1488 4128 ecalcs.ecalcs#12.INPB
w 776 4002 100 0 n#35 ecalcs.ecalcs#34.VAL 768 4000 832 4000 832 4256 352 4256 352 4192 480 4192 ecalcs.ecalcs#34.INPA
w 432 4098 100 0 n#38 hwin.hwin#16.in 432 4096 480 4096 ecalcs.ecalcs#34.INPD
w 432 4130 100 0 n#37 hwin.hwin#17.in 432 4128 480 4128 ecalcs.ecalcs#34.INPC
w 432 4162 100 0 n#36 hwin.hwin#15.in 432 4160 480 4160 ecalcs.ecalcs#34.INPB
w 1784 3378 100 0 n#30 hwin.hwin#28.in 1792 3376 1824 3376 ecalcs.ecalcs#42.INPC
w 1432 3746 100 0 n#27 hwin.hwin#26.in 1424 3744 1488 3744 ecalcs.ecalcs#12.SDIS
w 2200 3970 100 0 n#25 eaos.eaos#13.OUT 2192 3968 2256 3968 hwout.hwout#14.outp
w 1832 4002 100 0 n#24 ecalcs.ecalcs#12.FLNK 1776 4000 1936 4000 eaos.eaos#13.SLNK
w 622 3522 100 0 n#7 hwin.hwin#6.in 608 3520 672 3520 672 3456 704 3456 ecalcs.ecalcs#3.INPA
w 430 4642 100 0 n#5 hwin.hwin#2.in 416 4640 480 4640 eais.eais#0.INP
w 382 3362 100 0 n#4 eaos.eaos#1.VAL 256 3360 544 3360 544 3424 704 3424 ecalcs.ecalcs#3.INPB
s 640 2720 100 0 Resolution of PWM output in %
s 2592 2496 100 0 Thermal Management System
s 2368 2544 100 0 John Maclean
s 2368 2496 100 0 RGO Cambridge
s 2592 2560 100 0 File: tmsRadPanel
s 1904 3616 100 0 Sim = + 0.1 deg per scan at 100% heater dmd
s 960 4096 100 0 Max temp change produced
s 976 4080 100 0 by heater
[cell use]
use ebos 2176 3127 100 0 ebos#50
xform 0 2304 3216
p 2240 3088 100 0 1 OMSL:closed_loop
p 2240 3024 100 0 1 ONAM:ON
p 2240 3056 100 0 1 ZNAM:OFF
p 2288 3120 100 1024 1 name:$(top)tms:rad$(panel)Dmd
p 2432 3184 75 768 -1 pproc(OUT):PP
use hwin 896 2647 100 0 hwin#47
xform 0 992 2688
p 992 2688 100 2048 -1 val(in):5
use hwin 1272 4056 100 0 hwin#40
xform 0 1344 4096
p 1264 4094 100 0 -1 val(in):5
use hwin 440 3480 100 0 hwin#6
xform 0 512 3520
p 160 3502 100 0 -1 val(in):$(top)tms:radHeatDmd
use hwin 248 4600 100 0 hwin#2
xform 0 320 4640
p -96 4624 100 0 -1 val(in):$(top)ANB$(sens_box):ExtTemp1
use hwin 264 4120 100 0 hwin#15
xform 0 336 4160
p -32 4142 100 0 -1 val(in):$(top)tms:radHeatSimFbk
use hwin 264 4056 100 0 hwin#16
xform 0 336 4096
p -64 4078 100 0 -1 val(in):$(top)tms:radHeatSimFactor
use hwin 264 4088 100 0 hwin#17
xform 0 336 4128
p -48 4110 100 0 -1 val(in):$(top)tms:rad$(panel)Dmd
use hwin 1272 4120 100 0 hwin#18
xform 0 1344 4160
p 1008 4142 100 0 -1 val(in):$(top)tms:chillerDmd
use hwin 1256 3704 100 0 hwin#26
xform 0 1328 3744
p 1072 3726 100 0 -1 val(in):$(top)simFull
use hwin 1624 3336 100 0 hwin#28
xform 0 1696 3376
p 1504 3376 100 0 -1 val(in):$(top)tms:enable
use ecalcs 1152 2567 100 0 ecalcs#44
xform 0 1296 2832
p 1120 2528 100 0 1 CALC:A<=L?100:A-L
p 1264 2560 100 1024 1 name:$(top)tms:rad$(panel)Count
use ecalcs 1824 2967 100 0 ecalcs#42
xform 0 1968 3232
p 1840 2928 100 0 1 CALC:C?A>=B:0
p 1840 2864 100 0 1 DISV:1
p 1840 2896 100 0 1 SCAN:1 second
p 1936 2960 100 1024 1 name:$(top)tms:rad$(panel)SetDmd
p 1792 3440 75 1280 -1 pproc(INPA):PP
p 1792 3408 75 1280 -1 pproc(INPB):PP
use ecalcs 504 3720 100 0 ecalcs#34
xform 0 624 3984
p 480 3678 100 0 1 CALC:A*B+(1-A)*C*D
p 592 3712 100 1024 1 name:$(top)tms:rad$(panel)SimHeat
use ecalcs 1512 3688 100 0 ecalcs#12
xform 0 1632 3952
p 1520 3614 100 0 1 CALC:A+(B*C)
p 1520 3646 100 0 1 DISV:0
p 1520 3582 100 0 1 SCAN:10 second
p 1600 3680 100 1024 1 name:$(top)tms:rad$(panel)Sim
p 1456 4128 75 1280 -1 pproc(INPB):PP
use ecalcs 728 2984 100 0 ecalcs#3
xform 0 848 3248
p 720 2942 100 0 1 CALC:A*B/100
p 720 2912 100 0 1 EGU:%
p 816 2976 100 1024 1 name:$(top)tms:rad$(panel)CalcDmd
use hwout 2488 3144 100 0 hwout#10
xform 0 2560 3184
p 2560 3216 100 0 -1 val(outp):$(top)ANB$(heat_box):binOut2 .PP
use hwout 2280 3928 100 0 hwout#14
xform 0 2352 3968
p 2464 3950 100 0 -1 val(outp):$(top)tms:rad$(panel)Temp.PROC
use eaos 24 3272 100 0 eaos#1
xform 0 128 3360
p 64 3230 100 0 1 DRVH:100
p 64 3198 100 0 1 DRVL:0
p 64 3134 100 0 1 EGU:%
p 64 3166 100 0 1 PREC:0
p 112 3264 100 1024 1 name:$(top)tms:rad$(panel)Trim
use eaos 1960 3912 100 0 eaos#13
xform 0 2064 4000
p 2048 3904 100 1024 1 name:$(top)tms:rad$(panel)SimProc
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
