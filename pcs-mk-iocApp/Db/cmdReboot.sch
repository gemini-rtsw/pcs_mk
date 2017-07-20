[schematic2]
uniq 17
[tools]
[detail]
w 1667 1539 100 0 n#1 hwout.hwout#110.outp 1664 1536 1664 1536 eseqs.eseqs#86.LNK2
w 1667 2083 100 0 n#2 hwout.hwout#108.outp 1664 2080 1664 2080 eseqs.initseq.LNK3
w 1667 2115 100 0 n#3 hwout.hwout#106.outp 1664 2112 1664 2112 eseqs.initseq.LNK2
w 1312 2051 100 0 n#4 hwin.hwin#75.in 1280 2048 1344 2048 eseqs.initseq.DOL4
w 1312 2083 100 0 n#5 hwin.hwin#100.in 1280 2080 1344 2080 eseqs.initseq.DOL3
w 1312 2115 100 0 n#6 hwin.hwin#98.in 1280 2112 1344 2112 eseqs.initseq.DOL2
w 1904 2147 100 0 n#7 eseqs.initseq.LNK1 1664 2144 2144 2144 ecars.initC.IVAL
w 1856 1571 100 0 n#7 eseqs.eseqs#86.LNK1 1664 1568 2048 1568 2048 2144 junction
w 1840 2051 100 0 n#7 eseqs.initseq.LNK4 1664 2048 2016 2048 2016 2144 junction
w 1312 1539 100 0 n#8 hwin.hwin#94.in 1280 1536 1344 1536 eseqs.eseqs#86.DOL2
w 1312 1571 100 0 n#9 hwin.hwin#105.in 1280 1568 1344 1568 eseqs.eseqs#86.DOL1
w 1296 1219 100 0 n#10 hwin.hwin#84.in 1248 1216 1344 1216 eseqs.eseqs#86.SDIS
w 936 1795 100 0 n#11 efanouts.efanouts#77.LNK2 912 1792 960 1792 960 1248 1344 1248 eseqs.eseqs#86.SLNK
w 1312 1795 100 0 n#12 hwin.hwin#80.in 1280 1792 1344 1792 eseqs.initseq.SDIS
w 1128 1827 100 0 n#13 efanouts.efanouts#77.LNK1 912 1824 1344 1824 eseqs.initseq.SLNK
w 608 1747 100 0 n#14 ecad2.init.STLK 544 1744 672 1744 efanouts.efanouts#77.SLNK
w 1312 2147 100 0 n#15 hwin.hwin#36.in 1280 2144 1344 2144 eseqs.initseq.DOL1
w 1674 1514 -100 0 n#16 hwout.hwout#112.outp 1664 1504 1664 1504 eseqs.eseqs#86.LNK3
s 2624 112 100 0 John MAcleaen
s 2864 160 100 0 File: cmdReboot.sch
s 2864 96 100 0 Reboot command
s 2848 48 100 0 10 Sept 96
s 2624 160 100 0 Andy Foster
s 2608 80 100 0 RGO, Cambridge
s 3104 32 100 0 2
s 3200 32 100 0 15
[cell use]
use bc200tr 16 -120 -100 0 frame
xform 0 1696 1184
use hwout 1664 1495 100 0 hwout#110
xform 0 1760 1536
p 1760 1520 100 768 -1 val(outp):$(top)health .PP
use hwout 1664 2039 100 0 hwout#108
xform 0 1760 2080
p 1760 2064 100 768 -1 val(outp):$(top)health .PP
use hwout 1664 2071 100 0 hwout#106
xform 0 1760 2112
p 1760 2096 100 768 -1 val(outp):$(top)health .PP
use hwin 1112 1528 100 0 hwin#105
xform 0 1184 1568
p 1184 1552 100 1280 -1 val(in):$(car_busy)
use hwin 1112 2008 100 0 hwin#75
xform 0 1184 2048
p 1184 2032 100 1280 -1 val(in):$(car_idle)
use hwin 1112 2104 100 0 hwin#36
xform 0 1184 2144
p 1184 2128 100 1280 -1 val(in):$(car_busy)
use hwin 1112 1752 100 0 hwin#80
xform 0 1184 1792
p 1184 1776 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1080 1176 100 0 hwin#84
xform 0 1152 1216
p 1152 1200 100 1280 -1 val(in):$(top)simVSM
use hwin 1112 1496 100 0 hwin#94
xform 0 1184 1536
p 1091 1528 100 0 -1 val(in):2
use hwin 1112 2072 100 0 hwin#98
xform 0 1184 2112
p 1091 2104 100 0 -1 val(in):2
use hwin 1112 2040 100 0 hwin#100
xform 0 1184 2080
p 1091 2072 100 0 -1 val(in):0
use eseqs 1368 1160 100 0 eseqs#86
xform 0 1504 1408
p 1456 1182 100 0 0 DLY2:0.0
p 1456 1198 100 0 1 DLY3:1.0
p 1392 1646 100 0 -1 name:$(top)exec:bootSeq
p 1664 1578 75 0 -1 pproc(LNK1):PP
p 1664 1546 75 0 -1 pproc(LNK2):PP
p 1664 1514 75 0 -1 pproc(LNK3):PP
use eseqs 1368 1736 -100 0 initseq
xform 0 1504 1984
p 960 -164 100 0 0 DLY1:0.0
p 1456 1758 100 0 0 DLY2:0.0
p 1456 1774 100 0 1 DLY3:4.0
p 1408 2238 100 0 -1 name:$(top)exec:rebootSeqSim
p 1664 2154 75 0 -1 pproc(LNK1):PP
p 1664 2122 75 0 -1 pproc(LNK2):PP
p 1664 2090 75 0 -1 pproc(LNK3):PP
p 1664 2058 75 0 -1 pproc(LNK4):PP
use efanouts 696 1608 100 0 efanouts#77
xform 0 792 1760
p 688 1918 100 0 -1 name:$(top)exec:reboorFan
use esubs 2168 1128 100 0 esubs#71
xform 0 2288 1392
p 1856 1246 100 0 0 INAM:nullSub
p 2208 1134 100 0 1 SNAM:rebootSub
p 2192 1646 100 0 -1 name:$(top)exec:rebootsub
use ecad2 248 1656 -100 0 init
xform 0 384 1968
p 288 2456 100 0 0 FTVA:STRING
p 304 1998 100 0 1 SNAM:rebootCAD
p 320 2286 100 0 -1 name:$(top)reboot
use ecars 2168 1864 -100 0 initC
xform 0 2304 2032
p 2240 2206 100 0 -1 name:$(top)rebootC
use hwout 1664 1463 100 0 hwout#112
xform 0 1760 1504
p 1760 1488 100 768 -1 val(outp):$(top)iocStats:SysReset .PP
[comments]
