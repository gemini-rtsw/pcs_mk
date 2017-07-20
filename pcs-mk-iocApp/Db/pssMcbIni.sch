[schematic2]
uniq 86
[tools]
[detail]
w -2472 1218 100 0 n#85 eseqs.eseqs#74.LNK1 -2464 1216 -2432 1216 hwout.hwout#76.outp
w -2472 1186 100 0 n#84 eseqs.eseqs#74.LNK2 -2464 1184 -2432 1184 hwout.hwout#77.outp
w -2472 1154 100 0 n#83 eseqs.eseqs#74.LNK3 -2464 1152 -2432 1152 hwout.hwout#78.outp
w -2472 1122 100 0 n#82 eseqs.eseqs#74.LNK4 -2464 1120 -2432 1120 hwout.hwout#79.outp
w -2440 1090 100 0 n#81 eseqs.eseqs#74.LNK5 -2464 1088 -2368 1088 -2368 1056 -2272 1056 outhier.FLNK.p
w -2880 898 100 0 n#75 inhier.UpdateIn.P -2928 896 -2784 896 eseqs.eseqs#74.SLNK
w -350 24 100 0 n#73 ecalcs.$(top)MCB$(box):$(mot)ParamErr.SLNK -336 352 -352 352 -352 -352 -1056 -352 -1056 -384 -1456 -384 eais.$(top)MCB$(box):$(mot)EncRatRbk.FLNK
w -1824 290 100 0 n#70 eaos.$(top)MCB$(box):$(mot)Limit.DOL -1360 288 -2240 288 ecalcs.ecalcs#64.VAL
w -2648 290 100 0 n#69 hwin.hwin#68.in -2688 288 -2560 288 -2560 416 -2528 416 ecalcs.ecalcs#64.INPC
w -2664 386 100 0 n#67 hwin.hwin#66.in -2688 384 -2592 384 -2592 448 -2528 448 ecalcs.ecalcs#64.INPB
w -2632 482 100 0 n#65 hwin.hwin#62.in -2688 480 -2528 480 ecalcs.ecalcs#64.INPA
w -824 258 100 0 n#46 eaos.$(top)MCB$(box):$(mot)Limit.VAL -1104 256 -496 256 -496 608 -336 608 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPE
w -984 34 100 0 n#45 eais.$(top)MCB$(box):$(mot)LimitRbk.VAL -1456 32 -464 32 -464 576 -336 576 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPF
w -584 -124 100 0 n#36 outhier.EncRatioOut.p -240 -128 -880 -128 -880 -192 -1104 -192 eaos.$(top)MCB$(box):$(mot)EncRatio.VAL
w -430 232 100 0 n#36 junction -432 -128 -432 544 -336 544 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPG
w -952 -414 100 0 n#44 eais.$(top)MCB$(box):$(mot)EncRatRbk.VAL -1456 -416 -400 -416 -400 512 -336 512 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPH
w -1048 482 100 0 n#42 eais.$(top)MCB$(box):$(mot)SlopeRbk.VAL -1456 480 -592 480 -592 640 -336 640 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPD
w -808 706 100 0 n#41 eaos.$(top)MCB$(box):$(mot)Slope.VAL -1104 704 -464 704 -464 672 -336 672 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPC
w -952 930 100 0 n#39 eais.$(top)MCB$(box):$(mot)MaxVelRbk.VAL -1456 928 -400 928 -400 704 -336 704 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPB
w -760 1154 100 0 n#38 eaos.$(top)MCB$(box):$(mot)MaxVel.VAL -1104 1152 -368 1152 -368 736 -336 736 ecalcs.$(top)MCB$(box):$(mot)ParamErr.INPA
w -1744 -364 100 0 n#32 hwin.encRatioRbk.in -1728 -368 -1712 -368 eais.$(top)MCB$(box):$(mot)EncRatRbk.INP
w -1032 -222 100 0 n#29 eaos.$(top)MCB$(box):$(mot)EncRatio.OUT -1104 -224 -912 -224 hwout.encRatio.outp
w -1032 226 100 0 n#24 eaos.$(top)MCB$(box):$(mot)Limit.OUT -1104 224 -912 224 hwout.limit.outp
w -1744 84 100 0 n#21 hwin.limitRbk.in -1728 80 -1712 80 eais.$(top)MCB$(box):$(mot)LimitRbk.INP
w -1032 674 100 0 n#16 eaos.$(top)MCB$(box):$(mot)Slope.OUT -1104 672 -912 672 hwout.slope.outp
w -1744 532 100 0 n#11 hwin.slopeRbk.in -1728 528 -1712 528 eais.$(top)MCB$(box):$(mot)SlopeRbk.INP
w -1026 1122 100 0 n#7 eaos.$(top)MCB$(box):$(mot)MaxVel.OUT -1104 1120 -912 1120 hwout.maxVel.outp
w -1738 980 100 0 n#5 hwin.maxVelRbk.in -1728 976 -1712 976 eais.$(top)MCB$(box):$(mot)MaxVelRbk.INP
s -528 -768 100 0 RGO Cambridge
s -528 -704 100 0 John Maclean
s -320 -768 100 0 File: pssMcbIni.sch
s -320 -704 100 0 Master Cylinder Node Box Initialisation
n -2704 -320 -2112 -80 100
Software step limit = (EGUF/ESLO)/LIMIT_RATIO
Note: LIMIT_RATIO is required because there is
not enough space in the CAN message to send the
full software limit Therefore LIMIT_RATIO is
used to reduce the number of bits sent to >= 16 
_
[cell use]
use hwout -816 1072 100 0 maxVel
xform 0 -816 1120
p -704 1102 100 0 -1 val(outp):CAN#MCB$(box)$(mot)_$(I)
use hwout -816 624 100 0 slope
xform 0 -816 672
p -704 654 100 0 -1 val(outp):CAN#MCB$(box)$(mot)_$(I)
use hwout -816 176 100 0 limit
xform 0 -816 224
p -704 206 100 0 -1 val(outp):CAN#MCB$(box)$(mot)_$(I)
use hwout -816 -272 100 0 encRatio
xform 0 -816 -224
p -704 -242 100 0 -1 val(outp):CAN#MCB$(box)$(mot)_$(I)
use hwout -2408 1176 100 0 hwout#76
xform 0 -2336 1216
p -2336 1216 100 1536 -1 val(outp):$(top)MCB$(box):$(mot):MaxVel.PROC .PP
use hwout -2408 1144 100 0 hwout#77
xform 0 -2336 1184
p -2336 1184 100 1536 -1 val(outp):$(top)MCB$(box):$(mot):Slope.PROC .PP
use hwout -2408 1112 100 0 hwout#78
xform 0 -2336 1152
p -2336 1152 100 1536 -1 val(outp):$(top)MCB$(box):$(mot):Limit.PROC .PP
use hwout -2408 1080 100 0 hwout#79
xform 0 -2336 1120
p -2336 1120 100 1536 -1 val(outp):$(top)MCB$(box):$(mot):EncRatio.PROC .PP
use eseqs -2760 808 100 0 eseqs#74
xform 0 -2624 1056
p -2672 800 100 1024 1 name:$(top)MCB$(box):$(mot):update
p -2672 766 100 0 1 DLY1:0.1
p -2672 734 100 0 1 DLY2:0.1
p -2672 702 100 0 1 DLY3:0.1
p -2672 670 100 0 1 DLY4:0.1
p -2672 638 100 0 1 DLY5:0.1
use outhier -248 -168 100 0 EncRatioOut
xform 0 -256 -128
use outhier -2280 1016 100 0 FLNK
xform 0 -2288 1056
use hwin -2856 248 100 0 hwin#68
xform 0 -2784 288
p -2944 286 100 0 -1 val(in):1000
use hwin -2864 352 100 0 hwin#66
xform 0 -2784 384
p -3008 414 100 0 -1 val(in):$(top)MCB$(box):$(mot):MotDmd.ESLO
use hwin -2864 448 100 0 hwin#62
xform 0 -2784 480
p -3008 510 100 0 -1 val(in):$(top)MCB$(box):$(mot):MotDmd.EGUF
use hwin -1920 928 100 0 maxVelRbk
xform 0 -1824 976
p -2224 958 100 0 -1 val(in):CAN#MCB$(box)$(mot)_$(I)
use hwin -1920 480 100 0 slopeRbk
xform 0 -1824 528
p -2224 510 100 0 -1 val(in):CAN#MCB$(box)$(mot)_$(I)
use hwin -1920 32 100 0 limitRbk
xform 0 -1824 80
p -2224 62 100 0 -1 val(in):CAN#MCB$(box)$(mot)_$(I)
use hwin -1920 -416 100 0 encRatioRbk
xform 0 -1824 -368
p -2224 -386 100 0 -1 val(in):CAN#MCB$(box)$(mot)_$(I)
use ecalcs -2504 8 100 0 ecalcs#64
xform 0 -2384 272
p -2720 -18 100 0 1 name:$(top)MCB$(box):$(mot)CalcLimit
p -2592 -50 100 0 1 CALC:(A/B*C)
use ecalcs -312 264 100 0 $(top)MCB$(box):$(mot)ParamErr
xform 0 -192 528
p -429 744 100 0 0 CALC:(A-B)+(C-D)+(E-F)+(G-H)
p -543 694 100 0 0 DESC:MCB$(box) $(mot) parameter error
p -368 382 100 0 0 LSV:MAJOR
p -368 478 100 0 0 LOW:-1.0
p -368 510 100 0 0 HIGH:1.0
p -368 446 100 0 0 HHSV:MAJOR
p -368 414 100 0 0 HSV:MAJOR
p -368 574 100 0 0 HIHI:1
p -368 542 100 0 0 LOLO:-1
p -368 350 100 0 0 LLSV:MAJOR
p -320 798 100 0 -1 name:$(top)MCB$(box):$(mot):ParamErr
use bc200tr -3120 -984 -100 0 frame
xform 0 -1440 320
use inhier -2992 -240 100 0 -limitIn
xform 0 -2864 -224
use inhier -2992 -144 100 0 +limitIn
xform 0 -2864 -128
use inhier -2920 856 100 0 UpdateIn
xform 0 -2928 896
use eais -1688 872 100 0 $(top)MCB$(box):$(mot)MaxVelRbk
xform 0 -1584 944
p -1680 846 100 0 1 SCAN:I/O Intr
p -1826 1064 100 0 0 DTYP:CANbus
p -1968 814 100 0 0 LINR:NO CONVERSION
p -1968 686 100 0 0 EGU:setps/second
p -1923 1017 100 0 0 DESC:MCB$(box) $(mot) max vel readback
p -1680 1022 100 0 -1 name:$(top)MCB$(box):$(mot):MaxVelRbk
use eais -1688 424 100 0 $(top)MCB$(box):$(mot)SlopeRbk
xform 0 -1584 496
p -1923 569 100 0 0 DESC:MCB$(box) $(mot) accel slope readback
p -1826 616 100 0 0 DTYP:CANbus
p -1968 238 100 0 0 EGU:steps/sec/sec
p -1968 494 100 0 0 SCAN:I/O Intr
p -1968 366 100 0 0 LINR:NO CONVERSION
p -1680 574 100 0 -1 name:$(top)MCB$(box):$(mot):SlopeRbk
use eais -1688 -24 100 0 $(top)MCB$(box):$(mot)LimitRbk
xform 0 -1584 48
p -1923 121 100 0 0 DESC:MCB$(box) $(mot) limit (steps * 1000)
p -1826 168 100 0 0 DTYP:CANbus
p -1968 -210 100 0 0 EGU:steps * 1000
p -1968 46 100 0 0 SCAN:I/O Intr
p -1968 -82 100 0 0 LINR:NO CONVERSION
p -1696 110 100 0 -1 name:$(top)MCB$(box):$(mot):LimitRbk
use eais -1688 -472 100 0 $(top)MCB$(box):$(mot)EncRatRbk
xform 0 -1584 -400
p -1923 -327 100 0 0 DESC:Enc bits/step readback
p -1826 -280 100 0 0 DTYP:CANbus
p -1968 -658 100 0 0 EGU:Enc bits/step
p -1696 -498 100 0 1 SCAN:I/O Intr
p -1968 -530 100 0 0 LINR:NO CONVERSION
p -1696 -322 100 0 -1 name:$(top)MCB$(box):$(mot):EncRatRbk
use eaos -1336 1064 -100 0 $(top)MCB$(box):$(mot)MaxVel
xform 0 -1232 1152
p -1473 1386 100 0 0 DTYP:CANbus
p -1616 1166 100 0 0 PINI:NO
p -1392 878 100 0 0 EGU:steps/second
p -1616 732 100 0 0 def(OUT):0.0e+00
p -1580 1338 100 0 0 DESC:MCB$(box) $(mot) max velocity
p -1328 1230 100 0 -1 name:$(top)MCB$(box):$(mot):MaxVel
p -1200 1054 100 0 1 SIML:$(top)simFull
use eaos -1336 616 100 0 $(top)MCB$(box):$(mot)Slope
xform 0 -1232 704
p -1473 938 100 0 0 DTYP:CANbus
p -1616 718 100 0 0 PINI:NO
p -1392 430 100 0 0 EGU:steps/sec/sec
p -1616 284 100 0 0 def(OUT):0.0e+00
p -1580 890 100 0 0 DESC:MCB$(box) $(mot) accel slope
p -1344 782 100 0 -1 name:$(top)MCB$(box):$(mot):Slope
p -1216 574 100 0 1 SIML:$(top)simFull
use eaos -1336 168 -100 0 $(top)MCB$(box):$(mot)Limit
xform 0 -1232 256
p -1473 490 100 0 0 DTYP:CANbus
p -1616 270 100 0 0 PINI:NO
p -1392 -18 100 0 0 EGU:steps * 1000
p -1616 -164 100 0 0 def(OUT):0.0e+00
p -1580 442 100 0 0 DESC:MCB$(box) $(mot) limit (steps * 1000)
p -1328 158 100 0 -1 name:$(top)MCB$(box):$(mot):Limit
p -1392 288 75 1280 -1 pproc(DOL):PP
p -1232 126 100 0 1 SIML:$(top)simFull
use eaos -1408 -288 100 0 $(top)MCB$(box):$(mot)EncRatio
xform 0 -1232 -192
p -1473 42 100 0 0 DTYP:CANbus
p -1616 -178 100 0 0 PINI:NO
p -1392 -466 100 0 0 EGU:Enc bits/step
p -1616 -612 100 0 0 def(OUT):0.0e+00
p -1580 -6 100 0 0 DESC:MCB$(box) $(mot) encoder bits/step
p -1376 -114 100 0 -1 name:$(top)MCB$(box):$(mot):EncRatio
p -1248 -322 100 0 1 SIML:$(top)simFull
[comments]
