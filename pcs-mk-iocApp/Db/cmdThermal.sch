[schematic2]
uniq 86
[tools]
[detail]
w 1218 1744 100 0 n#70 junction 1216 1968 1216 1472 1536 1472 eseqs.eseqs#83.DOL2
w 2088 2146 100 0 n#78 eseqs.thermalseq.LNK1 1856 2144 2368 2144 ecars.thermalC.IVAL
w 1864 2082 100 0 n#78 eseqs.thermalseq.LNK3 1856 2080 1920 2080 1920 2144 junction
w 1864 1442 100 0 n#78 eseqs.eseqs#83.LNK3 1856 1440 1920 1440 1920 1504 1856 1504 eseqs.eseqs#83.LNK1
w 2274 1848 100 0 n#78 junction 1920 1504 2272 1504 2272 2144 junction
w 1186 1512 100 0 n#85 efanouts.efanouts#63.LNK2 1120 1792 1184 1792 1184 1184 1536 1184 eseqs.eseqs#83.SLNK
w 1848 1483 100 0 n#79 eseqs.eseqs#83.LNK2 1856 1472 1888 1472 hwout.hwout#84.outp
w 1480 1443 100 0 n#77 hwin.hwin#80.in 1472 1440 1536 1440 eseqs.eseqs#83.DOL3
w 1480 1155 100 0 n#76 hwin.hwin#82.in 1472 1152 1536 1152 eseqs.eseqs#83.SDIS
w 1480 1507 100 0 n#75 hwin.hwin#81.in 1472 1504 1536 1504 eseqs.eseqs#83.DOL1
w 1848 2123 100 0 n#74 eseqs.thermalseq.LNK2 1856 2112 1888 2112 hwout.hwout#73.outp
w 968 1971 100 0 n#70 ecad2.thermal.VALB 768 1968 1216 1968 1216 2112 1536 2112 eseqs.thermalseq.DOL2
w 1480 2083 100 0 n#69 hwin.hwin#35.in 1472 2080 1536 2080 eseqs.thermalseq.DOL3
w 1480 1795 100 0 n#68 hwin.hwin#67.in 1472 1792 1536 1792 eseqs.thermalseq.SDIS
w 1304 1827 100 0 n#65 efanouts.efanouts#63.LNK1 1120 1824 1536 1824 eseqs.thermalseq.SLNK
w 800 1747 100 0 n#64 ecad2.thermal.STLK 768 1744 880 1744 efanouts.efanouts#63.SLNK
w 1480 2147 100 0 n#41 hwin.hwin#32.in 1472 2144 1536 2144 eseqs.thermalseq.DOL1
s 2816 112 100 0 THERMAL command
s 2512 176 100 0 Andy Foster
s 2496 128 100 0 RGO, Cambridge
s 2848 176 100 0 Gemini PCS
[cell use]
use hwout 1888 2071 100 0 hwout#73
xform 0 1984 2112
p 1984 2096 100 768 -1 val(outp):$(top)stateThermal .PP
use hwout 1888 1431 100 0 hwout#84
xform 0 1984 1472
p 1984 1456 100 768 -1 val(outp):$(top)tms:enable .PP
use eseqs 1560 1736 -100 0 thermalseq
xform 0 1696 1984
p 1152 -164 100 0 0 DLY1:0.0
p 1648 1774 100 0 0 DLY2:1.0
p 1648 1774 100 0 1 DLY3:1.0
p 1568 2238 100 0 -1 name:$(top):exec:thermalSeqSim
p 1856 2154 75 0 -1 pproc(LNK1):PP
p 1856 2122 75 0 -1 pproc(LNK2):PP
p 1856 2090 75 0 -1 pproc(LNK3):PP
p 1152 1660 100 0 0 typ(LNK2):path
use eseqs 1560 1096 -100 0 eseqs#83
xform 0 1696 1344
p 1152 -804 100 0 0 DLY1:0.0
p 1648 1134 100 0 0 DLY2:1.0
p 1648 1134 100 0 1 DLY3:1.0
p 1568 1598 100 0 -1 name:$(top):exec:thermalSeq
p 1856 1514 75 0 -1 pproc(LNK1):PP
p 1856 1482 75 0 -1 pproc(LNK2):PP
p 1856 1450 75 0 -1 pproc(LNK3):PP
p 1152 1020 100 0 0 typ(LNK2):path
p 1648 1102 100 0 1 DISV:0
use hwin 1304 2040 100 0 hwin#35
xform 0 1376 2080
p 1376 2064 100 1280 -1 val(in):$(car_idle)
use hwin 1304 2104 100 0 hwin#32
xform 0 1376 2144
p 1376 2128 100 1280 -1 val(in):$(car_busy)
use hwin 1304 1752 100 0 hwin#67
xform 0 1376 1792
p 1376 1776 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1304 1400 100 0 hwin#80
xform 0 1376 1440
p 1376 1424 100 1280 -1 val(in):$(car_idle)
use hwin 1304 1464 100 0 hwin#81
xform 0 1376 1504
p 1376 1488 100 1280 -1 val(in):$(car_busy)
use hwin 1304 1112 100 0 hwin#82
xform 0 1376 1152
p 1376 1136 100 1280 -1 val(in):$(top)simNotVSM
use efanouts 904 1608 100 0 efanouts#63
xform 0 1000 1760
p 864 1902 100 0 -1 name:$(top)exec:thermalfan
use bc200tr -96 -104 -100 0 frame
xform 0 1584 1200
use ecad2 472 1656 -100 0 thermal
xform 0 608 1968
p 512 2424 100 0 0 FTVB:LONG
p 528 2142 100 0 1 SNAM:thermalCAD
p 512 -1192 100 0 0 def(OUTA):0.0
p 528 2286 100 0 -1 name:$(top)thermal
use ecars 2392 1864 -100 0 thermalC
xform 0 2528 2032
p 2448 2206 100 0 -1 name:$(top)thermalC
[comments]
