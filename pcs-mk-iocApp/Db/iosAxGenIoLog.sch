[schematic2]
uniq 27
[tools]
[detail]
w 840 1307 100 0 n#26 hwin.hwin#25.in 832 1296 896 1296 eais.eais#24.SDIS
w 846 1362 100 0 n#22 hwin.hwin#23.in 832 1360 896 1360 eais.eais#24.INP
w 840 1595 100 0 n#21 hwin.hwin#19.in 832 1584 896 1584 eais.eais#18.SDIS
w 846 1650 100 0 n#16 hwin.hwin#17.in 832 1648 896 1648 eais.eais#18.INP
w 1870 242 100 0 n#14 hwin.hwin#13.in 1856 240 1920 240 eais.eais#15.INP
w 1870 594 100 0 n#11 hwin.hwin#12.in 1856 592 1920 592 eais.eais#10.INP
w 1870 946 100 0 n#8 hwin.hwin#7.in 1856 944 1920 944 eais.eais#9.INP
w 1870 1298 100 0 n#5 hwin.hwin#4.in 1856 1296 1920 1296 eais.eais#6.INP
w 2214 1618 100 0 n#2 ebos.ebos#0.OUT 2192 1616 2272 1616 hwout.hwout#1.outp
s 176 1792 100 0 They exist as a sink for messages from the boxes
s 176 1856 200 0 These 2 records are permenantly disabled
s 2736 -16 100 0 File: iosAxGenIoLog.sch
s 2736 -80 100 0 Axial node box fast data logging
s 2528 -64 100 0 RGO Cambridge
s 2528 -32 100 0 John Maclean
[cell use]
use hwin 640 1255 100 0 hwin#25
xform 0 736 1296
p 736 1296 100 2048 -1 val(in):1
use eais 920 1256 100 0 eais#24
xform 0 1024 1328
p 944 1214 100 0 1 DTYP:CANbus
p 944 1150 100 0 1 EGU:Sample
p 944 1118 100 0 1 LINR:NO CONVERSION
p 944 1182 100 0 1 SCAN:I/O Intr
p 1008 1248 100 1024 1 name:$(top)$(type)$(box):DACtoJoc
use hwin 664 1320 100 0 hwin#23
xform 0 736 1360
p 736 1360 100 2048 -1 val(in):CAN#$(type)$(box):DAC
use hwin 640 1543 100 0 hwin#19
xform 0 736 1584
p 736 1584 100 2048 -1 val(in):1
use eais 920 1544 100 0 eais#18
xform 0 1024 1616
p 944 1502 100 0 1 DTYP:CANbus
p 944 1438 100 0 1 EGU:Sample
p 944 1406 100 0 1 LINR:NO CONVERSION
p 944 1470 100 0 1 SCAN:I/O Intr
p 1008 1536 100 1024 1 name:$(top)$(type)$(box):jocIpVoltage
use hwin 664 1608 100 0 hwin#17
xform 0 736 1648
p 736 1648 100 2048 -1 val(in):CAN#$(type)$(box):jocVoltage
use eais 1944 136 100 0 eais#15
xform 0 2048 208
p 1968 94 100 0 1 DTYP:CANbus
p 1968 30 100 0 1 EGU:bits
p 1968 -2 100 0 1 LINR:NO CONVERSION
p 1968 62 100 0 1 SCAN:I/O Intr
p 2032 128 100 1024 1 name:$(top)$(type)$(box):logLCFilt
use eais 1944 488 100 0 eais#10
xform 0 2048 560
p 1968 446 100 0 1 DTYP:CANbus
p 1968 382 100 0 1 EGU:bits
p 1968 350 100 0 1 LINR:NO CONVERSION
p 1968 414 100 0 1 SCAN:I/O Intr
p 2032 480 100 1024 1 name:$(top)$(type)$(box):logLC
use eais 1944 840 100 0 eais#9
xform 0 2048 912
p 1968 798 100 0 1 DTYP:CANbus
p 1968 734 100 0 1 EGU:bits
p 1968 702 100 0 1 LINR:NO CONVERSION
p 1968 766 100 0 1 SCAN:I/O Intr
p 2032 832 100 1024 1 name:$(top)$(type)$(box):logDac
use eais 1944 1192 100 0 eais#6
xform 0 2048 1264
p 1968 1150 100 0 1 DTYP:CANbus
p 1968 1086 100 0 1 EGU:Sample
p 1968 1054 100 0 1 LINR:NO CONVERSION
p 1968 1118 100 0 1 SCAN:I/O Intr
p 2032 1184 100 1024 1 name:$(top)$(type)$(box):logSample
use hwin 1688 200 100 0 hwin#13
xform 0 1760 240
p 1760 240 100 2048 -1 val(in):CAN#$(type)$(box):logLCFilt
use hwin 1688 552 100 0 hwin#12
xform 0 1760 592
p 1760 592 100 2048 -1 val(in):CAN#$(type)$(box):logLC
use hwin 1688 904 100 0 hwin#7
xform 0 1760 944
p 1760 944 100 2048 -1 val(in):CAN#$(type)$(box):logDac
use hwin 1688 1256 100 0 hwin#4
xform 0 1760 1296
p 1760 1296 100 2048 -1 val(in):CAN#$(type)$(box):logSample
use hwout 2296 1576 100 0 hwout#1
xform 0 2368 1616
p 2368 1616 100 1536 -1 val(outp):CAN#$(type)$(box)logOnOff
use ebos 1960 1560 100 0 ebos#0
xform 0 2064 1648
p 1984 1518 100 0 1 DTYP:CANbus
p 1984 1454 100 0 1 ONAM:ON
p 2144 1454 100 0 1 OSV:MINOR
p 1984 1486 100 0 1 ZNAM:OFF
p 2144 1486 100 0 1 ZSV:NO_ALARM
p 2048 1552 100 1024 1 name:$(top)$(type)$(box):logControl
use bc200tr -64 -296 -100 0 frame
xform 0 1616 1008
[comments]
