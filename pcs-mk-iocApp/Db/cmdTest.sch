[schematic2]
uniq 103
[tools]
[detail]
w 578 1291 100 0 n#101 hwin.hwin#100.in 608 1280 608 1280 ecalcs.ecalcs#87.INPB
w 584 1315 100 0 n#93 hwin.hwin#90.in 608 1312 608 1312 ecalcs.ecalcs#87.INPA
w 584 1251 100 0 n#89 hwin.hwin#80.in 608 1248 608 1248 ecalcs.ecalcs#87.INPC
w 1074 1123 100 0 n#102 ecalcs.ecalcs#87.VAL 896 1120 1312 1120 eseqs.eseqs#78.DOL3
w 1656 1122 100 0 n#69 eseqs.eseqs#78.LNK3 1632 1120 1728 1120 1728 1184 junction
w 1730 1648 100 0 n#69 eseqs.eseqs#78.LNK1 1632 1184 1728 1184 1728 2064 junction
w 1648 2034 100 0 n#69 eseqs.testseq.LNK2 1632 2032 1712 2032 1712 2064 junction
w 1704 2066 100 0 n#69 eseqs.testseq.LNK1 1632 2064 1824 2064 ecars.testC.IVAL
w 1272 1154 100 0 n#86 hwin.hwin#85.in 1280 1152 1312 1152 eseqs.eseqs#78.DOL2
w 1720 1154 100 0 n#84 eseqs.eseqs#78.LNK2 1632 1152 1856 1152 hwout.hwout#83.outp
w 994 1312 100 0 n#82 efanouts.efanouts#72.LNK2 928 1712 992 1712 992 864 1312 864 eseqs.eseqs#78.SLNK
w 1272 835 100 0 n#77 hwin.hwin#81.in 1280 832 1312 832 eseqs.eseqs#78.SDIS
w 1272 1187 100 0 n#75 hwin.hwin#79.in 1280 1184 1312 1184 eseqs.eseqs#78.DOL1
w 1096 1746 100 0 n#74 efanouts.efanouts#72.LNK1 928 1744 1312 1744 eseqs.testseq.SLNK
w 600 1666 100 0 n#73 ecad2.test.STLK 560 1664 688 1664 efanouts.efanouts#72.SLNK
w 1272 1715 100 0 n#71 hwin.hwin#70.in 1280 1712 1312 1712 eseqs.testseq.SDIS
w 1272 2035 100 0 n#58 hwin.hwin#33.in 1280 2032 1312 2032 eseqs.testseq.DOL2
w 1272 2067 100 0 n#57 hwin.hwin#29.in 1280 2064 1312 2064 eseqs.testseq.DOL1
s 2592 2352 80 1536 $Id: cmdTest.sch,v 1.3 2001/09/07 22:08:54 mbec Exp $
s 2944 96 100 0 TEST command
s 2944 160 100 0 Gemini PCS
s 2592 96 100 0 RGO, Cambridge
s 2624 160 100 0 Andy Foster
[cell use]
use hwin 416 1239 100 0 hwin#100
xform 0 512 1280
p 512 1264 100 1280 -1 val(in):$(car_error)
use hwin 440 1272 100 0 hwin#90
xform 0 512 1312
p 512 1312 100 2048 -1 val(in):$(top)exec:health
use hwin 1112 1112 100 0 hwin#85
xform 0 1184 1152
p 1091 1144 100 0 -1 val(in):0
use hwin 1112 792 100 0 hwin#81
xform 0 1184 832
p 1184 816 100 1280 -1 val(in):$(top)simNotVSM
use hwin 440 1208 100 0 hwin#80
xform 0 512 1248
p 512 1232 100 1280 -1 val(in):$(car_idle)
use hwin 1112 1144 100 0 hwin#79
xform 0 1184 1184
p 1184 1168 100 1280 -1 val(in):$(car_busy)
use hwin 1112 1672 100 0 hwin#70
xform 0 1184 1712
p 1184 1696 100 1280 -1 val(in):$(top)simVSM
use hwin 1112 1992 100 0 hwin#33
xform 0 1184 2032
p 1184 2016 100 1280 -1 val(in):$(car_idle)
use hwin 1112 2024 100 0 hwin#29
xform 0 1184 2064
p 1184 2048 100 1280 -1 val(in):$(car_busy)
use ecalcs 632 840 100 0 ecalcs#87
xform 0 752 1104
p 608 798 100 0 1 CALC:A?B:C
p 720 832 100 1024 1 name:$(top)exec:testCalc
use hwout 1880 1112 100 0 hwout#83
xform 0 1952 1152
p 2064 1150 100 0 -1 val(outp):$(top)exec:healthFanout.PROC
use eseqs 1336 776 -100 0 eseqs#78
xform 0 1472 1024
p 1408 750 100 0 1 DISV:0
p 928 -1124 100 0 0 DLY1:0.0
p 1408 782 100 0 1 DLY2:0
p 1408 718 100 0 1 DLY3:1.0
p 928 732 100 0 0 def(LNK1):0.0
p 928 668 100 0 0 def(LNK2):0.0
p 1376 1262 100 0 1 name:$(top)exec:testSeq
p 1280 1120 75 1280 -1 pproc(DOL3):PP
p 1632 1194 75 0 -1 pproc(LNK1):PP
p 1632 1162 75 0 -1 pproc(LNK2):PP
p 1648 1120 75 1024 -1 pproc(LNK3):PP
use eseqs 1336 1656 -100 0 testseq
xform 0 1472 1904
p 1408 1630 100 0 1 DISV:0
p 928 -244 100 0 0 DLY1:0.0
p 1408 1662 100 0 1 DLY2:1.0
p 928 1612 100 0 0 def(LNK1):0.0
p 928 1548 100 0 0 def(LNK2):0.0
p 1376 2142 100 0 -1 name:$(top)exec:testSeqSim
p 1632 2074 75 0 -1 pproc(LNK1):PP
p 1632 2042 75 0 -1 pproc(LNK2):PP
use efanouts 712 1528 100 0 efanouts#72
xform 0 808 1680
p 688 1838 100 0 -1 name:$(top)exec:testfan
use bc200tr 16 -120 -100 0 frame
xform 0 1696 1184
use ecad2 264 1576 -100 0 test
xform 0 400 1888
p 304 2376 100 0 0 FTVA:STRING
p 336 2078 100 0 1 SNAM:testCAD
p 304 -1272 100 0 0 def(OUTA):$(top)testbi
p 336 2206 100 0 -1 name:$(top)test
p 560 1920 75 768 -1 pproc(OUTA):PP
use ecars 1848 1784 -100 0 testC
xform 0 1984 1952
p 1920 2126 100 0 -1 name:$(top)testC
[comments]
