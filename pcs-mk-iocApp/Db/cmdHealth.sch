[schematic2]
uniq 54
[tools]
[detail]
w 1128 -5 100 0 n#53 cmdPsuStat.cmdPsuStat#51.SLINK 1600 1136 1600 -16 704 -16 704 1824 576 1824 eseqs.eseqs#37.LNK9
w 2024 1307 100 0 n#52 cmdPsuStat.cmdPsuStat#51.VAL 1984 1136 1984 1296 2112 1296 esels.esels#13.INPI
w 1768 1435 100 0 n#49 cmdBusStat.cmdBusStat#41.VAL 1344 928 1472 928 1472 1424 2112 1424 esels.esels#13.INPE
w 1784 1403 100 0 n#48 cmdBusStat.cmdBusStat#40.VAL 1344 640 1504 640 1504 1392 2112 1392 esels.esels#13.INPF
w 1800 1371 100 0 n#47 cmdBusStat.cmdBusStat#39.VAL 1344 352 1536 352 1536 1360 2112 1360 esels.esels#13.INPG
w 1816 1339 100 0 n#46 cmdBusStat.cmdBusStat#38.VAL 1344 64 1568 64 1568 1328 2112 1328 esels.esels#13.INPH
w 740 955 100 0 n#45 eseqs.eseqs#37.LNK8 576 1856 736 1856 736 64 960 64 cmdBusStat.cmdBusStat#38.SLNK
w 772 1115 100 0 n#44 eseqs.eseqs#37.LNK7 576 1888 768 1888 768 352 960 352 cmdBusStat.cmdBusStat#39.SLNK
w 804 1275 100 0 n#43 eseqs.eseqs#37.LNK6 576 1920 800 1920 800 640 960 640 cmdBusStat.cmdBusStat#40.SLNK
w 836 1435 100 0 n#42 eseqs.eseqs#37.LNK5 576 1952 832 1952 832 928 960 928 cmdBusStat.cmdBusStat#41.SLNK
w 2824 1355 100 0 n#36 hwout.hwout#19.outp 2848 1344 2848 1344 embbos.embbos#10.OUT
w 1352 -21 100 0 n#18 esels.esels#13.SLNK 2112 1168 2080 1168 2080 -32 672 -32 672 1760 576 1760 eseqs.eseqs#37.FLNK
w 2504 1346 100 0 n#17 esels.esels#13.FLNK 2400 1408 2464 1408 2464 1344 2592 1344 embbos.embbos#10.SLNK
w 2472 1378 100 0 n#16 esels.esels#13.VAL 2400 1376 2592 1376 embbos.embbos#10.DOL
w 1752 1467 100 0 n#15 cmdBusStat.cmdBusStat#3.VAL 1344 1216 1440 1216 1440 1456 2112 1456 esels.esels#13.INPD
w 1784 1499 100 0 n#14 cmdBusStat.cmdBusStat#2.VAL 1344 1504 1504 1504 1504 1488 2112 1488 esels.esels#13.INPC
w 1800 1531 100 0 n#12 cmdBusStat.cmdBusStat#1.VAL 1344 1792 1536 1792 1536 1520 2112 1520 esels.esels#13.INPB
w 1816 1563 100 0 n#11 cmdBusStat.cmdBusStat#0.VAL 1344 2080 1568 2080 1568 1552 2112 1552 esels.esels#13.INPA
w 750 2083 100 0 n#8 eseqs.eseqs#37.LNK1 576 2080 960 2080 cmdBusStat.cmdBusStat#0.SLNK
w 734 2051 100 0 n#7 eseqs.eseqs#37.LNK2 576 2048 928 2048 928 1792 960 1792 cmdBusStat.cmdBusStat#1.SLNK
w 892 1755 100 0 n#6 eseqs.eseqs#37.LNK3 576 2016 896 2016 896 1504 960 1504 cmdBusStat.cmdBusStat#2.SLNK
w 860 1595 100 0 n#5 eseqs.eseqs#37.LNK4 576 1984 864 1984 864 1216 960 1216 cmdBusStat.cmdBusStat#3.SLNK
s 2592 96 100 0 John Maclean
s 2592 48 100 0 RGO Cambridge
s 2832 96 100 0 File: cmdHealth.sch
s 2832 32 100 0 Health status
s 2576 2288 80 1536 $Id: cmdHealth.sch,v 1.4 2001/09/07 22:08:50 mbec Exp $
[cell use]
use cmdPsuStat 1600 1047 100 0 cmdPsuStat#51
xform 0 1792 1184
use esubs 256 983 100 0 esubs#50
xform 0 400 1248
p 99 1435 100 0 0 DESC:Resets CAN driver for bus (A)
p -32 1102 100 0 0 INAM:nullSub
p 288 976 100 0 1 SNAM:engBusReset
p 384 1488 100 1024 -1 name:$(top)exec:engBusReset
use cmdBusStat 984 840 100 0 cmdBusStat#41
xform 0 1152 976
p 1040 878 100 0 1 seta:bus can5
use cmdBusStat 984 552 100 0 cmdBusStat#40
xform 0 1152 688
p 1040 590 100 0 1 seta:bus can6
use cmdBusStat 984 264 100 0 cmdBusStat#39
xform 0 1152 400
p 1040 302 100 0 1 seta:bus can7
use cmdBusStat 984 -24 100 0 cmdBusStat#38
xform 0 1152 112
p 1040 14 100 0 1 seta:bus can8
use cmdBusStat 984 1128 100 0 cmdBusStat#3
xform 0 1152 1264
p 1040 1166 100 0 1 seta:bus can4
use cmdBusStat 984 1416 100 0 cmdBusStat#2
xform 0 1152 1552
p 1040 1454 100 0 1 seta:bus can3
use cmdBusStat 984 1704 100 0 cmdBusStat#1
xform 0 1152 1840
p 1040 1742 100 0 1 seta:bus can2
use cmdBusStat 984 1992 100 0 cmdBusStat#0
xform 0 1152 2128
p 1040 2030 100 0 1 seta:bus can1
use eseqs 256 1671 100 0 eseqs#37
xform 0 416 1920
p 336 1664 100 0 1 SCAN:10 second
p 416 2144 100 1024 -1 name:$(top)exec:healthFanout
p 592 2080 75 1024 -1 pproc(LNK1):PP
p 592 2048 75 1024 -1 pproc(LNK2):PP
p 592 2016 75 1024 -1 pproc(LNK3):PP
p 592 1984 75 1024 -1 pproc(LNK4):PP
p 592 1952 75 1024 -1 pproc(LNK5):PP
p 592 1920 75 1024 -1 pproc(LNK6):PP
p 592 1888 75 1024 -1 pproc(LNK7):PP
p 592 1856 75 1024 -1 pproc(LNK8):PP
p 592 1824 75 1024 -1 pproc(LNK9):PP
use ebos 2712 1928 100 0 ebos#24
xform 0 2816 2016
p 2752 1854 100 0 1 ONAM:Error
p 2752 1886 100 0 1 ZNAM:OK
p 2800 1920 100 1024 1 name:$(top)exec:busOverrunSim
use ebos 2328 1928 100 0 ebos#23
xform 0 2432 2016
p 2368 1854 100 0 1 ONAM:Error
p 2368 1886 100 0 1 ZNAM:OK
p 2416 1920 100 1024 1 name:$(top)exec:busErrorSim
use ebos 1880 1928 100 0 ebos#22
xform 0 1984 2016
p 1920 1854 100 0 1 ONAM:Error
p 1920 1886 100 0 1 ZNAM:OK
p 1968 1920 100 1024 1 name:$(top)exec:busOffSim
use hwout 2872 1304 100 0 hwout#19
xform 0 2944 1344
p 2944 1344 100 1536 -1 val(outp):$(top)health .PP .MS
use esels 2136 1096 100 0 esels#13
xform 0 2256 1360
p 2128 1054 100 0 1 SELM:High Signal
p 2224 1088 100 1024 1 name:$(top)exec:healthSel
p 2112 1552 75 1280 -1 palrm(INPA):MS
p 2112 1520 75 1280 -1 palrm(INPB):MS
p 2112 1488 75 1280 -1 palrm(INPC):MS
p 2112 1456 75 1280 -1 palrm(INPD):MS
p 2112 1424 75 1280 -1 palrm(INPE):MS
p 2112 1392 75 1280 -1 palrm(INPF):MS
p 2112 1360 75 1280 -1 palrm(INPG):MS
p 2112 1328 75 1280 -1 palrm(INPH):MS
p 2112 1296 75 1280 -1 palrm(INPI):MS
use embbos 2616 1256 100 0 embbos#10
xform 0 2720 1344
p 2656 1230 100 0 1 OMSL:closed_loop
p 3008 1166 100 0 1 ONST:WARNING
p 2784 1166 100 0 1 ONSV:MINOR
p 2656 1166 100 0 1 ONVL:1
p 3008 1134 100 0 1 TWST:BAD
p 2784 1134 100 0 1 TWSV:MAJOR
p 2656 1134 100 0 1 TWVL:2
p 3008 1198 100 0 1 ZRST:GOOD
p 2784 1198 100 0 1 ZRSV:NO_ALARM
p 2656 1198 100 0 1 ZRVL:0
p 2704 1248 100 1024 1 name:$(top)exec:health
p 2592 1376 75 1280 -1 palrm(DOL):MS
p 2880 1344 75 768 -1 palrm(OUT):MS
p 2848 1344 75 768 -1 pproc(OUT):PP
use bc200tr 0 -184 -100 0 frame
xform 0 1680 1120
[comments]
