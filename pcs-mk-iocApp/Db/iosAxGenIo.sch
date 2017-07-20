[schematic2]
uniq 104
[tools]
[detail]
w 2474 1643 100 0 n#103 embbos.embbos#100.OUT 2464 1632 2544 1632 hwout.hwout#102.outp
w 1664 1219 100 0 n#97 eseqs.eseqs#63.FLNK 1312 1216 2064 1216 2064 800 2272 800 iosBoxVersion.iosBoxVersion#95.SLNK
w 1192 610 100 0 n#91 hwin.hwin#92.in 1184 608 1248 608 eais.eais#93.INP
w 1192 882 100 0 n#88 hwin.hwin#89.in 1184 880 1248 880 eais.eais#90.INP
w 1320 1442 100 0 n#85 eseqs.eseqs#63.LNK4 1312 1440 1376 1440 hwout.hwout#81.outp
w 1320 1474 100 0 n#84 eseqs.eseqs#63.LNK3 1312 1472 1376 1472 hwout.hwout#80.outp
w 1320 1506 100 0 n#83 eseqs.eseqs#63.LNK2 1312 1504 1376 1504 hwout.hwout#79.outp
w 1320 1538 100 0 n#82 eseqs.eseqs#63.LNK1 1312 1536 1376 1536 hwout.hwout#78.outp
w 898 1448 100 0 n#77 estates.estates#74.FLNK 832 1632 896 1632 896 1216 992 1216 eseqs.eseqs#63.SLNK
w 706 1512 100 0 n#76 ebis.ebis#1.VAL 640 1408 704 1408 704 1568 544 1568 544 1616 576 1616 estates.estates#74.SDIS
w 552 1538 100 0 n#75 ebis.ebis#1.FLNK 640 1440 672 1440 672 1536 480 1536 480 1664 576 1664 576 1648 estates.estates#74.SLNK
w 1696 1411 100 0 n#73 iosAxGenIoBin.iosAxGenIoBin#22.SLNK 2272 1120 2128 1120 2128 1408 1312 1408 eseqs.eseqs#63.LNK5
w 344 450 100 0 n#56 hwin.hwin#57.in 336 448 400 448 embbis.embbis#58.INP
w 2480 1922 100 0 n#47 ebos.ebos#49.OUT 2464 1920 2544 1920 hwout.hwout#48.outp
w 2192 643 100 0 n#46 hwin.hwin#45.in 2208 640 2224 640 ebos.ebos#43.DOL
w 2496 578 100 0 n#44 ebos.ebos#43.OUT 2480 576 2560 576 hwout.hwout#42.outp
w 328 1394 100 0 n#41 hwin.hwin#39.in 320 1392 384 1392 ebis.ebis#1.SDIS
w 336 755 100 0 n#34 hwin.hwin#33.in 336 752 384 752 ebis.ebis#94.INP
w 328 1010 100 0 n#27 hwin.hwin#25.in 320 1008 384 1008 eais.eais#87.INP
w 936 1954 100 0 n#21 hwin.hwin#9.in 896 1952 1024 1952 eaos.eaos#3.DOL
w 1392 2082 100 0 n#20 hwin.hwin#10.in 1344 2080 1488 2080 eaos.eaos#4.DOL
w 1314 1832 100 0 n#19 eaos.eaos#3.OUT 1280 1888 1312 1888 1312 1728 hwout.hwout#12.outp
w 2256 2146 100 0 n#18 eaos.eaos#5.OUT 2224 2144 2336 2144 hwout.hwout#14.outp
w 1762 1960 100 0 n#17 eaos.eaos#4.OUT 1744 2016 1760 2016 1760 1856 1792 1856 hwout.hwout#13.outp
w 1872 2210 100 0 n#16 hwin.hwin#11.in 1824 2208 1968 2208 eaos.eaos#5.DOL
w 334 1458 100 0 n#2 hwin.hwin#0.in 320 1456 384 1456 ebis.ebis#1.INP
s 2592 96 100 0 Axial node box general I/O
s 2592 160 100 0 File: iosAxGenIo.sch
s 2336 96 100 0 RGO Cambridge
s 2336 160 100 0 John Maclean
n 192 2048 672 2272 100
P, I, & D terms for node box are sent
on recipt of a reset flag from the
node box OR when data base initialises
OR when the PropTerm ao record is
processed as the result of a dm screen
request. these are default values.
Individual values are set with PV
Load. 
_
[cell use]
use hwout 1400 1400 100 0 hwout#81
xform 0 1472 1440
p 1584 1438 100 0 -1 val(outp):$(top)$(type)$(box):loopControl.PROC .PP
use hwout 1400 1432 100 0 hwout#80
xform 0 1472 1472
p 1584 1470 100 0 -1 val(outp):$(top)$(type)$(box):DerivTerm.PROC .PP
use hwout 1400 1464 100 0 hwout#79
xform 0 1472 1504
p 1584 1502 100 0 -1 val(outp):$(top)$(type)$(box):IntegralTerm.PROC .PP
use hwout 1400 1496 100 0 hwout#78
xform 0 1472 1536
p 1584 1534 100 0 -1 val(outp):$(top)$(type)$(box):PropTerm.PROC .PP
use hwout 1336 1688 100 0 hwout#12
xform 0 1408 1728
p 1264 1678 100 0 -1 val(outp):CAN#$(type)$(box)PropTerm
use hwout 1816 1816 100 0 hwout#13
xform 0 1888 1856
p 1696 1806 100 0 -1 val(outp):CAN#$(type)$(box)IntegralTerm
use hwout 2360 2104 100 0 hwout#14
xform 0 2432 2144
p 2416 2094 100 0 -1 val(outp):CAN#$(type)$(box)DerivTerm
use hwout 2584 536 100 0 hwout#42
xform 0 2656 576
p 2624 526 100 0 -1 val(outp):CAN#$(type)$(box)reboot
use hwout 2568 1880 100 0 hwout#48
xform 0 2640 1920
p 2608 1870 100 0 -1 val(outp):CAN#$(type)$(box)loopControl
use hwout 2568 1592 100 0 hwout#102
xform 0 2640 1632
p 2656 1664 100 0 -1 val(outp):CAN#$(type)$(box)LCmsgRate
use embbos 2208 1543 100 0 embbos#100
xform 0 2336 1632
p 2144 1851 100 0 0 DESC:set load cell message rate
p 2272 1504 100 0 1 DTYP:CANbus
p 2768 1440 100 0 0 FFVL:1
p 2624 1440 100 0 1 FRST:4 Hz
p 2880 1440 100 0 1 FRSV:MINOR
p 2768 1440 100 0 1 FRVL:4
p 2176 1278 100 0 0 FTVL:0
p 2624 1408 100 0 1 FVST:5 Hz
p 2880 1408 100 0 1 FVSV:MINOR
p 2768 1408 100 0 1 FVVL:5
p 2272 1408 100 0 1 NOBT:4
p 2272 1472 100 0 1 OMSL:supervisory
p 2624 1536 100 0 1 ONST:1 Hz
p 2880 1536 100 0 1 ONSV:NO_ALARM
p 2768 1536 100 0 1 ONVL:1
p 2272 1440 100 0 1 SCAN:Passive
p 2624 1376 100 0 1 SXST:10 Hz
p 2880 1376 100 0 1 SXSV:MINOR
p 2768 1376 100 0 1 SXVL:10
p 2624 1376 100 0 0 TEST:
p 2768 1376 100 0 0 TEVL:0
p 2624 1472 100 0 1 THST:3 Hz
p 2880 1472 100 0 1 THSV:MINOR
p 2768 1472 100 0 1 THVL:3
p 2624 1504 100 0 1 TWST:2 Hz
p 2880 1504 100 0 1 TWSV:MINOR
p 2768 1504 100 0 1 TWVL:2
p 2624 1568 100 0 1 ZRST:RTR
p 2880 1568 100 0 1 ZRSV:MINOR
p 2768 1568 100 0 1 ZRVL:0
p 2320 1536 100 1024 1 name:$(top)$(type)$(box):LcMsgRate
use hwin 1016 840 100 0 hwin#89
xform 0 1088 880
p 896 910 100 0 -1 val(in):CAN#$(type)$(box)BusStat_2
use hwin 168 712 100 0 hwin#33
xform 0 240 752
p 32 782 100 0 -1 val(in):CAN#$(type)$(box)mode
use hwin 152 968 100 0 hwin#25
xform 0 224 1008
p 32 1038 100 0 -1 val(in):CAN#$(type)$(box)BusStat_1
use hwin 152 1416 100 0 hwin#0
xform 0 224 1456
p -144 1438 100 0 -1 val(in):CAN#$(type)$(box)ResetBit
use hwin 728 1912 100 0 hwin#9
xform 0 800 1952
p 707 1944 100 0 -1 val(in):0.7
use hwin 1176 2040 100 0 hwin#10
xform 0 1248 2080
p 1155 2072 100 0 -1 val(in):100
use hwin 1656 2168 100 0 hwin#11
xform 0 1728 2208
p 1635 2200 100 0 -1 val(in):0
use hwin 152 1352 100 0 hwin#39
xform 0 224 1392
p -32 1374 100 0 -1 val(in):$(top)simFull
use hwin 2040 600 100 0 hwin#45
xform 0 2112 640
p 2019 632 100 0 -1 val(in):1
use hwin 168 408 100 0 hwin#57
xform 0 240 448
p 32 478 100 0 -1 val(in):CAN#$(type)$(box)AppStat_2
use hwin 1016 568 100 0 hwin#92
xform 0 1088 608
p 896 638 100 0 -1 val(in):CAN#$(type)$(box)BusStat_3
use iosBoxVersion 2272 743 100 0 iosBoxVersion#95
xform 0 2432 896
use ebis 408 1352 100 0 ebis#1
xform 0 512 1424
p 416 1230 100 0 1 DTYP:CANbus
p 416 1262 100 0 1 ONAM:Reset
p 416 1326 100 0 1 SCAN:2 second
p 416 1198 100 0 1 SIML:$(top)simFull .NPP .NMS
p 416 1134 100 0 1 SIMS:MINOR
p 416 1166 100 0 1 SIOL:0
p 416 1294 100 0 1 ZNAM:OK
p 352 1502 100 0 1 name:$(top)$(type)$(box):BoxReset
use ebis 384 647 100 0 ebis#94
xform 0 512 720
p 384 590 100 0 0 COSV:NO_ALARM
p 464 640 100 0 1 DTYP:CANbus
p 464 544 100 0 1 ONAM:Reprogram
p 384 622 100 0 0 OSV:MINOR
p 384 686 100 0 0 PRIO:HIGH
p 464 608 100 0 1 SCAN:I/O Intr
p 464 576 100 0 1 ZNAM:Normal
p 384 654 100 0 0 ZSV:NO_ALARM
p 576 784 100 1024 1 name:$(top)$(type)$(box):mode
use eais 1248 775 100 0 eais#90
xform 0 1376 848
p 1328 768 100 0 1 DTYP:CANbus
p 1328 736 100 0 1 LINR:NO CONVERSION
p 1328 704 100 0 1 SCAN:I/O Intr
p 1472 912 100 1024 1 name:$(top)$(type)$(box):lastCANerror
use eais 384 903 100 0 eais#87
xform 0 512 976
p 464 896 100 0 1 DTYP:CANbus
p 464 864 100 0 1 LINR:NO CONVERSION
p 464 832 100 0 1 SCAN:I/O Intr
p 608 1040 100 1024 1 name:$(top)$(type)$(box):busOffCount
use eais 1248 503 100 0 eais#93
xform 0 1376 576
p 1328 496 100 0 1 DTYP:CANbus
p 1328 400 100 0 1 EGU:s
p 1328 464 100 0 1 LINR:NO CONVERSION
p 1328 432 100 0 1 SCAN:I/O Intr
p 1472 640 100 1024 1 name:$(top)$(type)$(box):CANerrorTime
use estates 600 1560 100 0 estates#74
xform 0 704 1632
p 672 1550 100 0 1 DISV:0
p 696 1664 100 1024 1 name:$(top)$(type)$(box):updateDisable
use eseqs 1016 1128 100 0 eseqs#63
xform 0 1152 1376
p 1120 1166 100 0 1 DISV:1
p 1104 1136 100 0 1 DLY1:0.1
p 1104 1104 100 0 1 DLY2:0.1
p 1104 1072 100 0 1 DLY3:0.1
p 1104 1040 100 0 1 DLY4:0.1
p 1104 1008 100 0 1 DLY5:0.1
p 1104 976 100 0 1 DLY6:1.0
p 1108 1616 100 1024 1 name:$(top)$(type)$(box):update
p 1328 1536 75 1024 -1 pproc(LNK1):PP
p 1328 1504 75 1024 -1 pproc(LNK2):PP
p 1328 1472 75 1024 -1 pproc(LNK3):PP
p 1328 1440 75 1024 -1 pproc(LNK4):PP
p 1328 1408 75 1024 -1 pproc(LNK5):PP
p 1328 1376 75 1024 -1 pproc(LNK6):PP
use embbis 424 344 100 0 embbis#58
xform 0 528 416
p 464 334 100 0 1 DTYP:CANbus
p 464 78 100 0 1 NOBT:4
p 464 174 100 0 1 ONST:PWM
p 672 174 100 0 1 ONVL:1
p 464 240 100 0 1 SCAN:I/O Intr
p 464 302 100 0 1 SIML:$(top)simVSM .NPP .NMS
p 464 270 100 0 1 SIOL:0
p 400 110 100 0 -1 THST:
p 672 110 100 0 1 THVL:3
p 464 142 100 0 1 TWST:Motor
p 672 142 100 0 1 TWVL:2
p 464 206 100 0 1 ZRST:Binary
p 672 206 100 0 1 ZRVL:0
p 384 494 100 0 1 name:$(top)$(type)$(box):out1ModeStat
use ebos 2248 520 100 0 ebos#43
xform 0 2352 608
p 2288 494 100 0 1 DTYP:CANbus
p 2288 398 100 0 1 OMSL:supervisory
p 2288 430 100 0 1 ONAM:Reboot
p 2288 462 100 0 1 ZNAM:Normal
p 2224 686 100 0 1 name:$(top)$(type)$(box):reboot
use ebos 2232 1864 100 0 ebos#49
xform 0 2336 1952
p 2272 1838 100 0 1 DTYP:CANbus
p 2272 1742 100 0 1 OMSL:supervisory
p 2272 1774 100 0 1 ONAM:ON
p 2272 1806 100 0 1 ZNAM:OFF
p 2208 2030 100 0 1 name:$(top)$(type)$(box):loopControl
use iosAxGenIoAna 1432 88 100 0 iosAxGenIoAna#23
xform 0 1536 224
use iosAxGenIoBin 2328 1080 100 0 iosAxGenIoBin#22
xform 0 2432 1216
use eaos 1048 1832 100 0 eaos#3
xform 0 1152 1920
p 1088 1790 100 0 1 DISV:1
p 1088 1822 100 0 1 DTYP:CANbus
p 992 1870 100 0 0 HIGH:
p 1088 1790 100 0 0 PREC:0
p 1088 1758 100 0 1 SIML:$(top)simFull
p 992 2014 100 0 1 name:$(top)$(type)$(box):PropTerm
use eaos 1512 1960 100 0 eaos#4
xform 0 1616 2048
p 1552 1950 100 0 1 DTYP:CANbus
p 1232 1902 100 0 0 PREC:0
p 1440 2142 100 0 1 name:$(top)$(type)$(box):IntegralTerm
use eaos 1992 2088 100 0 eaos#5
xform 0 2096 2176
p 2032 2078 100 0 1 DTYP:CANbus
p 1920 2270 100 0 1 name:$(top)$(type)$(box):DerivTerm
use bc200tr -256 -120 -100 0 frame
xform 0 1424 1184
[comments]
