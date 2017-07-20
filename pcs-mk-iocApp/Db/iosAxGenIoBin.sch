[schematic2]
uniq 30
[tools]
[detail]
w 902 802 100 0 n#27 hwin.hwin#29.in 816 800 1024 800 ebis.ebis#28.INP
w 902 1570 100 0 n#24 hwin.hwin#26.in 816 1568 1024 1568 ebis.ebis#25.INP
w 1432 1186 100 0 n#23 inhier.SLNK.P 1408 1184 1504 1184 hwout.hwout#22.outp
w 2632 1186 100 0 n#20 embbos.embbos#19.OUT 2560 1184 2752 1184 hwout.hwout#13.outp
w 2638 1490 100 0 n#12 eaos.eaos#18.OUT 2560 1488 2752 1488 hwout.hwout#11.outp
w 2638 722 100 0 n#9 ebos.ebos#7.OUT 2560 720 2752 720 hwout.hwout#8.outp
w 902 2322 100 0 n#5 hwin.hwin#4.in 816 2320 1024 2320 ebis.ebis#3.INP
w 902 1954 100 0 n#2 hwin.hwin#1.in 816 1952 1024 1952 ebis.ebis#0.INP
s 2672 1344 100 0 Values for EGUF and EGUL should be set also.
s 2672 1376 100 0 in PWM and MOTOR modes
s 2672 1408 100 0 LINR should be set to LINEAR with PvLoad for outputs used
s 2992 160 100 0 Axial node box General binary I/O
s 3024 240 100 0 File: iosAxGenIoBin
s 2768 160 100 0 RGO Cambridge
s 2768 224 100 0 John Maclean
[cell use]
use hwin 648 760 100 0 hwin#29
xform 0 720 800
p 624 830 100 0 -1 val(in):CAN#$(type)$(box)BinReadBk_2
use ebis 1048 696 100 0 ebis#28
xform 0 1152 768
p 851 843 100 0 0 DESC:Demand readback
p 1088 670 100 0 1 DTYP:CANbus
p 1088 606 100 0 1 ONAM:One
p 1088 574 100 0 1 SCAN:I/O Intr
p 1088 638 100 0 1 ZNAM:Zero
p 992 846 100 0 1 name:$(top)$(type)$(box):binDmdRbk2
use hwin 648 1528 100 0 hwin#26
xform 0 720 1568
p 624 1598 100 0 -1 val(in):CAN#$(type)$(box)BinReadBk_1
use ebis 1048 1464 100 0 ebis#25
xform 0 1152 1536
p 851 1611 100 0 0 DESC:Demand readback
p 1088 1438 100 0 1 DTYP:CANbus
p 1088 1374 100 0 1 ONAM:One
p 1088 1342 100 0 1 SCAN:I/O Intr
p 1088 1406 100 0 1 ZNAM:Zero
p 992 1614 100 0 1 name:$(top)$(type)$(box):binDmdRbk1
use hwout 2776 680 100 0 hwout#8
xform 0 2848 720
p 2960 702 100 0 -1 val(outp):CAN#$(type)$(box)BinOutput_2
use hwout 2776 1448 100 0 hwout#11
xform 0 2848 1488
p 2960 1470 100 0 -1 val(outp):CAN#$(type)$(box)BinOutput_1
use hwout 2776 1144 100 0 hwout#13
xform 0 2848 1184
p 2960 1166 100 0 -1 val(outp):CAN#$(type)$(box)BinOut1Mode
use hwout 1528 1144 100 0 hwout#22
xform 0 1600 1184
p 1712 1182 100 0 -1 val(outp):$(top)$(type)$(box):binOut1Mode.PROC .PP
use inhier 1416 1144 100 0 SLNK
xform 0 1408 1184
use embbos 2328 1096 100 0 embbos#19
xform 0 2432 1184
p 2368 1086 100 0 1 DTYP:CANbus
p 2368 926 100 0 1 NOBT:8
p 2368 1022 100 0 1 ONST:PWM
p 2528 1022 100 0 1 ONVL:1
p 2368 958 100 0 1 SIML:$(top)simFull
p 2368 990 100 0 1 TWST:Motor
p 2528 990 100 0 1 TWVL:2
p 2368 1054 100 0 1 ZRST:Binary
p 2528 1054 100 0 1 ZRVL:0
p 2368 1262 100 0 1 name:$(top)$(type)$(box):binOut1Mode
use eaos 2328 1432 100 0 eaos#18
xform 0 2432 1520
p 2368 1422 100 0 1 DTYP:CANbus
p 2368 1358 100 0 1 LINR:NO CONVERSION
p 2368 1390 100 0 1 SIML:$(top)simFull
p 2368 1598 100 0 1 name:$(top)$(type)$(box):binOut1
use ebos 2328 664 100 0 ebos#7
xform 0 2432 752
p 2368 654 100 0 1 DTYP:CANbus
p 2368 590 100 0 1 ONAM:One
p 2368 558 100 0 1 SIML:$(top)simFull
p 2368 622 100 0 1 ZNAM:Zero
p 2304 830 100 0 1 name:$(top)$(type)$(box):binOut2
use hwin 648 1912 100 0 hwin#1
xform 0 720 1952
p 624 1982 100 0 -1 val(in):CAN#$(type)$(box)BinStatus_1
use hwin 648 2280 100 0 hwin#4
xform 0 720 2320
p 624 2350 100 0 -1 val(in):CAN#$(type)$(box)BinStatus_2
use ebis 1048 1848 100 0 ebis#0
xform 0 1152 1920
p 1088 1822 100 0 1 DTYP:CANbus
p 1088 1758 100 0 1 ONAM:One
p 1088 1726 100 0 1 SCAN:I/O Intr
p 1088 1790 100 0 1 ZNAM:Zero
p 992 1998 100 0 1 name:$(top)$(type)$(box):binIn1
use ebis 1048 2216 100 0 ebis#3
xform 0 1152 2288
p 1088 2190 100 0 1 DTYP:CANbus
p 1088 2126 100 0 1 ONAM:One
p 1088 2094 100 0 1 SCAN:I/O Intr
p 1088 2158 100 0 1 ZNAM:Zero
p 992 2366 100 0 1 name:$(top)$(type)$(box):binIn2
use bc200tr 176 -40 -100 0 frame
xform 0 1856 1264
[comments]
