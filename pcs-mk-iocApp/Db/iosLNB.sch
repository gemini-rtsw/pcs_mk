[schematic2]
uniq 41
[tools]
[detail]
w 1136 2123 100 0 n#40 estates.estates#37.SDIS 1232 2112 1088 2112 ebis.ebis#9.VAL
w 1136 2155 100 0 n#39 estates.estates#37.SLNK 1232 2144 1088 2144 ebis.ebis#9.FLNK
w 1488 2139 100 0 n#38 estates.estates#37.FLNK 1488 2128 1536 2128 iosBoxVersion.iosBoxVersion#35.SLNK
w 1592 1019 100 0 n#32 hwin.hwin#34.in 1600 1008 1632 1008 eais.eais#33.INP
w 1592 1499 100 0 n#31 hwin.hwin#29.in 1600 1488 1632 1488 eais.eais#30.INP
w 1592 1899 100 0 ss hwin.hwin#26.in 1600 1888 1632 1888 eais.eais#27.INP
w 952 2683 100 0 n#25 hwin.hwin#24.in 960 2672 992 2672 ebis.ebis#23.INP
w 792 1011 100 0 n#20 hwin.hwin#22.in 800 1008 832 1008 eais.eais#21.INP
w 792 1491 100 0 n#19 hwin.hwin#18.in 800 1488 832 1488 eais.eais#16.INP
w 2248 2562 100 0 n#17 ebos.ebos#14.OUT 2176 2560 2368 2560 hwout.hwout#15.outp
w 800 2099 100 0 n#13 hwin.hwin#11.in 816 2096 832 2096 ebis.ebis#9.SDIS
w 800 2163 100 0 n#12 hwin.hwin#10.in 816 2160 832 2160 ebis.ebis#9.INP
s 3024 528 100 0 Lateral Node Box
s 3024 592 100 0 File: iosLNB
s 2800 528 100 0 RGO Cambridge
s 2800 576 100 0 John Maclean
[cell use]
use estates 1232 2055 100 0 estates#37
xform 0 1360 2128
p 1328 2016 100 0 1 DISV:0
p 1344 2048 100 1024 1 name:$(top)LNB$(box):update
use iosBoxVersion 1536 2071 100 0 iosBoxVersion#35
xform 0 1696 2224
p 1712 2110 100 0 -1 setb:type LNB
use hwin 1408 967 100 0 hwin#34
xform 0 1504 1008
p 1504 1008 100 2048 -1 val(in):CAN#LNB$(box)CANerrorTime
use hwin 1408 1447 100 0 hwin#29
xform 0 1504 1488
p 1504 1488 100 2048 -1 val(in):CAN#LNB$(box)lastCANerror
use hwin 1408 1847 100 0 hwin#26
xform 0 1504 1888
p 1504 1888 100 2048 -1 val(in):CAN#LNB$(box)busOffCnt
use hwin 768 2631 100 0 hwin#24
xform 0 864 2672
p 864 2672 100 2048 -1 val(in):CAN#LNB$(box)mode
use hwin 632 1448 100 0 hwin#18
xform 0 704 1488
p 336 1486 100 0 -1 val(in):CAN#LNB$(box)Int_temp
use hwin 648 2120 100 0 hwin#10
xform 0 720 2160
p 368 2142 100 0 -1 val(in):CAN#LNB$(box)ResetBit
use hwin 648 2056 100 0 hwin#11
xform 0 720 2096
p 464 2078 100 0 -1 val(in):$(top)simFull
use hwin 632 968 100 0 hwin#22
xform 0 704 1008
p 336 1006 100 0 -1 val(in):CAN#LNB$(box)Plate_temp
use eais 1632 903 100 0 eais#33
xform 0 1760 976
p 1728 880 100 0 1 DTYP:CANbus
p 1728 848 100 0 1 EGU:s
p 1728 816 100 0 1 LINR:NO CONVERSION
p 1728 784 100 0 1 SCAN:I/O Intr
p 1856 1040 100 1024 1 name:$(top)LNB$(box):CANerrorTime
use eais 1632 1383 100 0 eais#30
xform 0 1760 1456
p 1728 1360 100 0 1 DTYP:CANbus
p 1728 1328 100 0 1 EGU:code
p 1728 1296 100 0 1 LINR:NO CONVERSION
p 1728 1264 100 0 1 SCAN:I/O Intr
p 1856 1520 100 1024 1 name:$(top)LNB$(box):lastCANerror
use eais 1632 1783 100 0 eais#27
xform 0 1760 1856
p 1728 1760 100 0 1 DTYP:CANbus
p 1728 1728 100 0 1 EGU:events
p 1728 1696 100 0 1 LINR:NO CONVERSION
p 1728 1664 100 0 1 SCAN:I/O Intr
p 1856 1920 100 1024 1 name:$(top)LNB$(box):busOffCount
use eais 856 1384 100 0 eais#16
xform 0 960 1456
p 896 1374 100 0 1 DTYP:CANbus
p 896 1310 100 0 1 EGU:Deg C
p 1120 1278 100 0 1 EGUF:130.61
p 896 1278 100 0 1 EGUL:-30.01
p 896 1182 100 0 1 HIGH:35
p 800 1454 100 0 0 HIHI:0.0000000e+00
p 1120 1246 100 0 1 HOPR:130
p 1120 1182 100 0 1 HSV:MINOR
p 896 1246 100 0 1 LOPR:-25
p 896 1214 100 0 1 LOW:-5.0
p 1120 1214 100 0 1 LSV:MINOR
p 1120 1310 100 0 1 PREC:2
p 896 1342 100 0 1 SCAN:I/O Intr
p 956 1520 100 1024 1 name:$(top)LNB$(box):internalTemp
use eais 856 904 100 0 eais#21
xform 0 960 976
p 896 894 100 0 1 DTYP:CANbus
p 896 830 100 0 1 EGU:Deg C
p 1120 798 100 0 1 EGUF:130.61
p 896 798 100 0 1 EGUL:-30.01
p 896 702 100 0 1 HIGH:35
p 800 974 100 0 0 HIHI:0.0000000e+00
p 1120 766 100 0 1 HOPR:130
p 1120 702 100 0 1 HSV:MINOR
p 896 766 100 0 1 LOPR:-25
p 896 734 100 0 1 LOW:-15.0
p 1120 734 100 0 1 LSV:MINOR
p 1120 830 100 0 1 PREC:2
p 896 862 100 0 1 SCAN:I/O Intr
p 956 1040 100 1024 1 name:$(top)LNB$(box):plateTemp
use ebis 992 2567 100 0 ebis#23
xform 0 1120 2640
p 1072 2544 100 0 1 DTYP:CANbus
p 1072 2448 100 0 1 ONAM:Reprogram
p 992 2542 100 0 0 OSV:MINOR
p 1072 2512 100 0 1 SCAN:I/O Intr
p 1072 2480 100 0 1 ZNAM:Normal
p 1168 2704 100 1024 1 name:$(top)LNB$(box):mode
use ebis 856 2056 100 0 ebis#9
xform 0 960 2128
p 896 2046 100 0 1 DTYP:CANbus
p 896 1950 100 0 1 ONAM:Reset
p 896 2014 100 0 1 SCAN:2 second
p 896 1918 100 0 1 SIML:$(top)simFull .Npp .NMS
p 896 1886 100 0 1 SIOL:0
p 896 1982 100 0 1 ZNAM:OK
p 972 2192 100 1024 1 name:$(top)LNB$(box):BoxReset
use hwout 2392 2520 100 0 hwout#15
xform 0 2464 2560
p 2592 2558 100 0 -1 val(outp):CAN#LNB$(box)reboot
use ebos 1944 2504 100 0 ebos#14
xform 0 2048 2592
p 1984 2494 100 0 1 DTYP:CANbus
p 1984 2398 100 0 1 OMSL:supervisory
p 1984 2430 100 0 1 ONAM:Reboot
p 1984 2462 100 0 1 ZNAM:Normal
p 2052 2672 100 1024 1 name:$(top)LNB$(box):reboot
use iosLatHydIo 2864 2048 100 0 iosLatHydIo#7
xform 0 2960 2168
p 2952 2088 100 256 -1 seta:chan 5
p 2896 2062 100 0 -1 setc:elem $(elem5)
use iosLatHydIo 2864 1712 100 0 iosLatHydIo#6
xform 0 2960 1832
p 2952 1752 100 256 -1 seta:chan 6
p 2896 1726 100 0 -1 setc:elem $(elem6)
use iosLatHydIo 2864 1392 100 0 iosLatHydIo#5
xform 0 2960 1512
p 2952 1432 100 256 -1 seta:chan 7
p 2896 1406 100 0 -1 setc:elem $(elem7)
use iosLatHydIo 2864 1056 100 0 iosLatHydIo#4
xform 0 2960 1176
p 2952 1096 100 256 -1 seta:chan 8
p 2896 1070 100 0 -1 setc:elem $(elem8)
use iosLatHydIo 2384 1056 100 0 iosLatHydIo#3
xform 0 2480 1176
p 2472 1096 100 256 -1 seta:chan 4
p 2416 1070 100 0 -1 setc:elem $(elem4)
use iosLatHydIo 2384 1392 100 0 iosLatHydIo#2
xform 0 2480 1512
p 2472 1432 100 256 -1 seta:chan 3
p 2416 1406 100 0 -1 setc:elem $(elem3)
use iosLatHydIo 2384 1712 100 0 iosLatHydIo#1
xform 0 2480 1832
p 2472 1752 100 256 -1 seta:chan 2
p 2416 1726 100 0 -1 setc:elem $(elem2)
use iosLatHydIo 2384 2048 100 0 iosLatHydIo#0
xform 0 2480 2168
p 2472 2088 100 256 -1 seta:chan 1
p 2416 2062 100 0 -1 setc:elem $(elem1)
use bc200tr 208 312 -100 0 frame
xform 0 1888 1616
[comments]
