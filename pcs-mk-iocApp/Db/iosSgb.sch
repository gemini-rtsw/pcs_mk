[schematic2]
uniq 74
[tools]
[detail]
w 2208 2251 100 0 n#71 eseqs.eseqs#63.LNK1 2192 2240 2272 2240 2272 2208 junction
w 2224 2211 100 0 n#71 eseqs.eseqs#63.LNK2 2192 2208 2304 2208 hwout.hwout#73.outp
w 1912 1803 100 0 n#72 eseqs.eseqs#63.FLNK 2192 1920 2272 1920 2272 1792 1600 1792 1600 1504 1664 1504 iosSgbChannel.iosSgbChannel#34.SLNK
w 3140 939 100 0 n#69 iosSgbChannel.iosSgbChannel#39.FLNK 3184 1120 3232 1120 3232 1056 3136 1056 3136 832 3072 832 3072 800 3104 800 iosBoxVersion.iosBoxVersion#53.SLNK
w 1840 2251 100 0 n#68 hwin.hwin#65.in 1856 2240 1872 2240 eseqs.eseqs#63.DOL1
w 1840 2219 100 0 n#67 hwin.hwin#66.in 1856 2208 1872 2208 eseqs.eseqs#63.DOL2
w 1628 2131 100 0 n#64 estates.estates#23.FLNK 1584 2352 1632 2352 1632 1920 1872 1920 eseqs.eseqs#63.SLNK
w 2376 1387 100 0 n#60 iosSgbChannel.iosSgbChannel#36.FLNK 3184 1504 3264 1504 3264 1376 1536 1376 1536 1120 1664 1120 iosSgbChannel.iosSgbChannel#37.SLNK
w 2672 1131 100 0 n#59 iosSgbChannel.iosSgbChannel#38.FLNK 2640 1120 2752 1120 iosSgbChannel.iosSgbChannel#39.SLNK
w 2128 1131 100 0 n#58 iosSgbChannel.iosSgbChannel#37.FLNK 2096 1120 2208 1120 iosSgbChannel.iosSgbChannel#38.SLNK
w 2672 1515 100 0 n#57 iosSgbChannel.iosSgbChannel#35.FLNK 2640 1504 2752 1504 iosSgbChannel.iosSgbChannel#36.SLNK
w 2128 1515 100 0 n#56 iosSgbChannel.iosSgbChannel#34.FLNK 2096 1504 2208 1504 iosSgbChannel.iosSgbChannel#35.SLNK
w 936 2747 100 0 n#51 hwin.hwin#49.in 944 2736 976 2736 ebis.ebis#52.INP
w 2392 859 100 0 n#46 hwin.hwin#48.in 2400 848 2432 848 eais.eais#47.INP
w 1528 859 100 0 n#45 hwin.hwin#43.in 1536 848 1568 848 eais.eais#44.INP
w 696 859 100 0 n#42 hwin.hwin#40.in 704 848 736 848 eais.eais#41.INP
w 1256 2339 100 0 n#33 ebis.ebis#9.VAL 1232 2336 1328 2336 estates.estates#23.SDIS
w 1256 2371 100 0 n#32 ebis.ebis#9.FLNK 1232 2368 1328 2368 estates.estates#23.SLNK
w 3064 2115 100 0 n#28 ebos.ebos#24.OUT 3072 2112 3104 2112 hwout.hwout#27.outp
w 856 1490 100 0 n#20 hwin.hwin#22.in 784 1488 976 1488 eais.eais#21.INP
w 856 1970 100 0 n#19 hwin.hwin#18.in 784 1968 976 1968 eais.eais#16.INP
w 2824 2482 100 0 n#17 ebos.ebos#14.OUT 2752 2480 2944 2480 hwout.hwout#15.outp
w 864 2322 100 0 n#13 hwin.hwin#11.in 800 2320 976 2320 ebis.ebis#9.SDIS
w 864 2386 100 0 n#12 hwin.hwin#10.in 800 2384 976 2384 ebis.ebis#9.INP
s 2320 1936 100 0 After this send RTRs to collect data for each channel
s 2320 1984 100 0 Calibration takes about 10 seconds.
s 3024 528 100 0 Strain Gauge node box
s 3024 592 100 0 File: iosSgb.sch
s 2800 576 100 0 John Maclean
s 2800 528 100 0 RGO Cambridge
s 1392 2576 100 0 When a reset rlag is received, a calibrate message is
s 1392 2544 100 0 automaticaly sent
s 1392 2512 100 0 The 'update' record allows automatic processing to be
s 1392 2480 100 0 disabled bu still allows the record to be processed via
s 1392 2448 100 0 the engineering display
[cell use]
use hwout 2304 2167 100 0 hwout#73
xform 0 2400 2208
p 2400 2208 100 1536 -1 val(outp):$(top)SGB$(box):calibrate .PP
use hwout 2968 2440 100 0 hwout#15
xform 0 3040 2480
p 3168 2478 100 0 -1 val(outp):CAN#SGB$(box)reboot
use hwout 3128 2072 100 0 hwout#27
xform 0 3200 2112
p 3200 2064 100 0 -1 val(outp):CAN#SGB$(box)Calibrate
use hwin 1664 2167 100 0 hwin#66
xform 0 1760 2208
p 1760 2208 100 2048 -1 val(in):0
use hwin 1664 2199 100 0 hwin#65
xform 0 1760 2240
p 1760 2240 100 2048 -1 val(in):1
use hwin 616 1448 100 0 hwin#22
xform 0 688 1488
p 320 1486 100 0 -1 val(in):CAN#SGB$(box)Plate_temp
use hwin 632 2280 100 0 hwin#11
xform 0 704 2320
p 448 2302 100 0 -1 val(in):$(top)simFull
use hwin 632 2344 100 0 hwin#10
xform 0 704 2384
p 352 2366 100 0 -1 val(in):CAN#SGB$(box)ResetBit
use hwin 616 1928 100 0 hwin#18
xform 0 688 1968
p 320 1966 100 0 -1 val(in):CAN#SGB$(box)Int_temp
use hwin 512 807 100 0 hwin#40
xform 0 608 848
p 608 848 100 2048 -1 val(in):CAN#SGB$(box)busOffCnt
use hwin 1344 807 100 0 hwin#43
xform 0 1440 848
p 1440 848 100 2048 -1 val(in):CAN#SGB$(box)lastCANerror
use hwin 2208 807 100 0 hwin#48
xform 0 2304 848
p 2304 848 100 2048 -1 val(in):CAN#SGB$(box)CANerrorTime
use hwin 752 2695 100 0 hwin#49
xform 0 848 2736
p 848 2736 100 2048 -1 val(in):CAN#SGB$(box)mode
use eseqs 1872 1831 100 0 eseqs#63
xform 0 2032 2080
p 1968 2000 100 0 1 DLY2:10.0
p 1984 1824 100 1024 1 name:$(top)SGB$(box):calSeq
p 1840 2240 75 1280 -1 pproc(DOL1):NPP
p 1840 2208 75 1280 -1 pproc(DOL2):NPP
p 2208 2240 75 1024 -1 pproc(LNK1):PP
p 2208 2208 75 1024 -1 pproc(LNK2):PP
use iosBoxVersion 3104 743 100 0 iosBoxVersion#53
xform 0 3264 896
p 3280 782 100 0 -1 setb:type SGB
use ebis 1000 2280 100 0 ebis#9
xform 0 1104 2352
p 1040 2270 100 0 1 DTYP:CANbus
p 1040 2174 100 0 1 ONAM:Reset
p 1040 2238 100 0 1 SCAN:2 second
p 1040 2142 100 0 1 SIML:$(top)simFull .Npp .NMS
p 1040 2110 100 0 1 SIOL:0
p 1040 2206 100 0 1 ZNAM:OK
p 1116 2416 100 1024 1 name:$(top)SGB$(box):BoxReset
use ebis 976 2631 100 0 ebis#52
xform 0 1104 2704
p 1056 2624 100 0 1 DTYP:CANbus
p 1056 2528 100 0 1 ONAM:Reprogram
p 976 2606 100 0 0 OSV:MINOR
p 1056 2592 100 0 1 SCAN:I/O Intr
p 1056 2560 100 0 1 ZNAM:Normal
p 1152 2768 100 1024 1 name:$(top)SGB$(box):mode
use eais 1000 1384 100 0 eais#21
xform 0 1104 1456
p 1040 1374 100 0 1 DTYP:CANbus
p 1040 1310 100 0 1 EGU:Deg C
p 1264 1278 100 0 1 EGUF:130.61
p 1040 1278 100 0 1 EGUL:-30.01
p 1040 1182 100 0 1 HIGH:35
p 944 1454 100 0 0 HIHI:0.0000000e+00
p 1264 1246 100 0 1 HOPR:130
p 1264 1182 100 0 1 HSV:MINOR
p 1040 1246 100 0 1 LOPR:-25
p 1040 1214 100 0 1 LOW:-15.0
p 1264 1214 100 0 1 LSV:MINOR
p 1264 1310 100 0 1 PREC:2
p 1040 1342 100 0 1 SCAN:I/O Intr
p 1100 1520 100 1024 1 name:$(top)SGB$(box):plateTemp
use eais 1000 1864 100 0 eais#16
xform 0 1104 1936
p 1040 1854 100 0 1 DTYP:CANbus
p 1040 1790 100 0 1 EGU:Deg C
p 1264 1758 100 0 1 EGUF:130.61
p 1040 1758 100 0 1 EGUL:-30.01
p 1040 1662 100 0 1 HIGH:35
p 944 1934 100 0 0 HIHI:0.0000000e+00
p 1264 1726 100 0 1 HOPR:130
p 1264 1662 100 0 1 HSV:MINOR
p 1040 1726 100 0 1 LOPR:-25
p 1040 1694 100 0 1 LOW:-5.0
p 1264 1694 100 0 1 LSV:MINOR
p 1264 1790 100 0 1 PREC:2
p 1040 1822 100 0 1 SCAN:I/O Intr
p 1100 2000 100 1024 1 name:$(top)SGB$(box):internalTemp
use eais 736 743 100 0 eais#41
xform 0 864 816
p 816 736 100 0 1 DTYP:CANbus
p 816 704 100 0 1 EGU:events
p 816 672 100 0 1 LINR:NO CONVERSION
p 816 640 100 0 1 SCAN:I/O Intr
p 944 880 100 1024 1 name:$(top)SGB$(box):busOffCount
use eais 1568 743 100 0 eais#44
xform 0 1696 816
p 1648 736 100 0 1 DTYP:CANbus
p 1648 704 100 0 1 EGU:code
p 1648 672 100 0 1 LINR:NO CONVERSION
p 1648 640 100 0 1 SCAN:I/O Intr
p 1776 880 100 1024 1 name:$(top)SGB$(box):lastCANerror
use eais 2432 743 100 0 eais#47
xform 0 2560 816
p 2512 736 100 0 1 DTYP:CANbus
p 2512 704 100 0 1 EGU:s
p 2512 672 100 0 1 LINR:NO CONVERSION
p 2512 640 100 0 1 SCAN:I/O Intr
p 2640 880 100 1024 1 name:$(top)SGB$(box):CANerrorTime
use iosSgbChannel 1752 1416 100 0 iosSgbChannel#34
xform 0 1880 1568
p 1744 1454 100 0 1 seta:chan 1
use iosSgbChannel 2296 1416 100 0 iosSgbChannel#35
xform 0 2424 1568
p 2288 1454 100 0 1 seta:chan 2
use iosSgbChannel 2840 1416 100 0 iosSgbChannel#36
xform 0 2968 1568
p 2832 1454 100 0 1 seta:chan 3
use iosSgbChannel 1752 1032 100 0 iosSgbChannel#37
xform 0 1880 1184
p 1744 1070 100 0 1 seta:chan 4
use iosSgbChannel 2296 1032 100 0 iosSgbChannel#38
xform 0 2424 1184
p 2288 1070 100 0 1 seta:chan 5
use iosSgbChannel 2840 1032 100 0 iosSgbChannel#39
xform 0 2968 1184
p 2832 1070 100 0 1 seta:chan 6
use ebos 2520 2424 100 0 ebos#14
xform 0 2624 2512
p 2560 2414 100 0 1 DTYP:CANbus
p 2560 2318 100 0 1 OMSL:supervisory
p 2560 2350 100 0 1 ONAM:Reboot
p 2560 2382 100 0 1 ZNAM:Normal
p 2628 2592 100 1024 1 name:$(top)SGB$(box):reboot
use ebos 2840 2056 100 0 ebos#24
xform 0 2944 2144
p 2848 2014 100 0 1 DTYP:CANbus
p 2928 2048 100 1024 1 name:$(top)SGB$(box):calibrate
use estates 1352 2280 100 0 estates#23
xform 0 1456 2352
p 1424 2254 100 0 1 DISV:0
p 1440 2272 100 1024 1 name:$(top)SGB$(box):update
use bc200tr 208 312 -100 0 frame
xform 0 1888 1616
[comments]
