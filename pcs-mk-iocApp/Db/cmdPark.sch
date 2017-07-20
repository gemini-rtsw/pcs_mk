[schematic2]
uniq 139
[tools]
[detail]
w 2722 907 100 0 n#136 hwin.hwin#106.in 2704 896 2800 896 egenSubF.egenSubF#91.INPP
w 2722 939 100 0 n#135 hwin.hwin#105.in 2704 928 2800 928 egenSubF.egenSubF#91.INPO
w 2722 971 100 0 n#134 hwin.hwin#104.in 2704 960 2800 960 egenSubF.egenSubF#91.INPN
w 2722 1003 100 0 n#133 hwin.hwin#103.in 2704 992 2800 992 egenSubF.egenSubF#91.INPM
w 2722 1035 100 0 n#132 hwin.hwin#102.in 2704 1024 2800 1024 egenSubF.egenSubF#91.INPL
w 2722 1067 100 0 n#131 hwin.hwin#101.in 2704 1056 2800 1056 egenSubF.egenSubF#91.INPK
w 2722 1099 100 0 n#130 hwin.hwin#100.in 2704 1088 2800 1088 egenSubF.egenSubF#91.INPJ
w 2722 1131 100 0 n#129 hwin.hwin#99.in 2704 1120 2800 1120 egenSubF.egenSubF#91.INPI
w 2722 1163 100 0 n#128 hwin.hwin#98.in 2704 1152 2800 1152 egenSubF.egenSubF#91.INPH
w 2722 1195 100 0 n#127 hwin.hwin#97.in 2704 1184 2800 1184 egenSubF.egenSubF#91.INPG
w 2722 1227 100 0 n#126 hwin.hwin#96.in 2704 1216 2800 1216 egenSubF.egenSubF#91.INPF
w 2722 1259 100 0 n#125 hwin.hwin#95.in 2704 1248 2800 1248 egenSubF.egenSubF#91.INPE
w 2722 1291 100 0 n#124 hwin.hwin#94.in 2704 1280 2800 1280 egenSubF.egenSubF#91.INPD
w 2722 1323 100 0 n#123 hwin.hwin#93.in 2704 1312 2800 1312 egenSubF.egenSubF#91.INPC
w 2722 1355 100 0 n#122 hwin.hwin#92.in 2704 1344 2800 1344 egenSubF.egenSubF#91.INPB
w 1640 779 100 0 n#87 hwin.hwin#86.in 1664 768 1664 768 ecalcs.ecalcs#66.SDIS
w 440 1611 100 0 n#85 hwin.hwin#84.in 464 1600 464 1600 ecad4.ecad4#81.INPD
w 440 1675 100 0 n#83 hwin.hwin#82.in 464 1664 464 1664 ecad4.ecad4#81.INPC
w 2640 1595 100 0 FLNK ecars.parkC.FLNK 2608 1584 2720 1584 outhier.FLNK.p
w 2640 1819 100 0 VAL ecars.parkC.VAL 2608 1808 2720 1808 outhier.VAL.p
w 1276 1123 100 0 n#70 efanouts.efanouts#56.LNK2 1184 1456 1280 1456 1280 800 1664 800 ecalcs.ecalcs#66.SLNK
w 1640 1163 100 0 n#69 hwin.hwin#68.in 1664 1152 1664 1152 ecalcs.ecalcs#66.INPB
w 1752 1291 100 0 n#67 ecalcs.ecalcs#66.VAL 1952 992 1984 992 1984 1280 1568 1280 1568 1184 1664 1184 ecalcs.ecalcs#66.INPA
w 1416 1787 100 0 n#65 eseqs.parkseq.DOL2 1664 1776 1216 1776 1216 1760 784 1760 ecad4.ecad4#81.VALB
w 1640 1755 100 0 n#62 hwin.hwin#25.in 1664 1744 1664 1744 eseqs.parkseq.DOL3
w 1640 1459 100 0 n#61 hwin.hwin#60.in 1664 1456 1664 1456 eseqs.parkseq.SDIS
w 2056 1747 100 0 n#59 eseqs.parkseq.LNK3 1984 1744 2176 1744 2176 1808 junction
w 2112 1811 100 0 n#59 eseqs.parkseq.LNK1 1984 1808 2288 1808 ecars.parkC.IVAL
w 1400 1491 100 0 n#58 efanouts.efanouts#56.LNK1 1184 1488 1664 1488 eseqs.parkseq.SLNK
w 840 1411 100 0 n#57 ecad4.ecad4#81.STLK 784 1408 944 1408 efanouts.efanouts#56.SLNK
w 1640 1811 100 0 n#38 hwin.hwin#22.in 1664 1808 1664 1808 eseqs.parkseq.DOL1
s 2400 1376 100 0 park state (from cmdPark.st)
s 2752 16 100 0 10 Sept 96
s 2864 128 100 0 Gemini PCS
s 2496 64 100 0 RGO, Cambridge
s 2512 112 100 0 Andy Foster
s 2848 64 100 0 PARK command
s 2992 0 100 0 13
s 3120 0 100 0 15
s 1984 1888 100 0 LNK2 should connect to a
s 1984 1856 100 0 stateParked SIR
s 960 1808 100 0 voluntarly disconnected
s 2368 464 100 0 used to archive the PCS volumes after UNPARK
[cell use]
use hwin 272 1559 100 0 hwin#84
xform 0 368 1600
p 368 1600 100 2048 -1 val(in):$(top)park:alarm
use hwin 272 1623 100 0 hwin#82
xform 0 368 1664
p 368 1664 100 2048 -1 val(in):$(top)zenithAngle
use hwin 1472 1111 100 0 hwin#68
xform 0 1568 1152
p 1568 1152 100 2048 -1 val(in):1
use hwin 1496 1416 100 0 hwin#60
xform 0 1568 1456
p 1568 1440 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1496 1768 100 0 hwin#22
xform 0 1568 1808
p 1568 1792 100 1280 -1 val(in):$(car_busy)
use hwin 1496 1704 100 0 hwin#25
xform 0 1568 1744
p 1568 1728 100 1280 -1 val(in):$(car_idle)
use hwin 1496 728 100 0 hwin#86
xform 0 1568 768
p 1568 752 100 1280 -1 val(in):$(top)simVSM
use hwin 2512 1303 100 0 hwin#92
xform 0 2608 1344
p 2608 1344 100 2048 -1 val(in):$(top)MCB001:M1:Encoder
use hwin 2512 1271 100 0 hwin#93
xform 0 2608 1312
p 2608 1312 100 2048 -1 val(in):$(top)MCB036:M1:Encoder
use hwin 2512 1239 100 0 hwin#94
xform 0 2608 1280
p 2608 1280 100 2048 -1 val(in):$(top)MCB035:M2:Encoder
use hwin 2512 1207 100 0 hwin#95
xform 0 2608 1248
p 2608 1248 100 2048 -1 val(in):$(top)MCB005:M1:Encoder
use hwin 2512 1175 100 0 hwin#96
xform 0 2608 1216
p 2608 1216 100 2048 -1 val(in):$(top)MCB006:M1:Encoder
use hwin 2512 1143 100 0 hwin#97
xform 0 2608 1184
p 2608 1184 100 2048 -1 val(in):$(top)MCB010:M1:Encoder
use hwin 2512 1111 100 0 hwin#98
xform 0 2608 1152
p 2608 1152 100 2048 -1 val(in):$(top)MCB027:M1:Encoder
use hwin 2512 1079 100 0 hwin#99
xform 0 2608 1120
p 2608 1120 100 2048 -1 val(in):$(top)MCB031:M1:Encoder
use hwin 2512 1047 100 0 hwin#100
xform 0 2608 1088
p 2608 1088 100 2048 -1 val(in):$(top)MCB032:M1:Encoder
use hwin 2512 1015 100 0 hwin#101
xform 0 2608 1056
p 2608 1056 100 2048 -1 val(in):$(top)MCB005:M2:Encoder
use hwin 2512 983 100 0 hwin#102
xform 0 2608 1024
p 2608 1024 100 2048 -1 val(in):$(top)MCB006:M2:Encoder
use hwin 2512 951 100 0 hwin#103
xform 0 2608 992
p 2608 992 100 2048 -1 val(in):$(top)MCB010:M2:Encoder
use hwin 2512 919 100 0 hwin#104
xform 0 2608 960
p 2608 960 100 2048 -1 val(in):$(top)MCB027:M2:Encoder
use hwin 2512 887 100 0 hwin#105
xform 0 2608 928
p 2608 928 100 2048 -1 val(in):$(top)MCB031:M2:Encoder
use hwin 2512 855 100 0 hwin#106
xform 0 2608 896
p 2608 896 100 2048 -1 val(in):$(top)MCB032:M2:Encoder
use egenSubF 2800 583 100 0 egenSubF#91
xform 0 2944 1008
p 2864 528 100 0 1 NOVA:16
p 2864 560 100 0 1 SNAM:refillProc
p 2944 1424 100 1024 -1 name:$(top)refill
use ecad4 464 1319 100 0 ecad4#81
xform 0 624 1696
p 400 1088 100 0 0 FTVB:LONG
p 544 1728 100 0 1 SNAM:parkCAD
p 624 2064 100 1024 -1 name:$(top)park
use estates 1376 375 100 0 estates#79
xform 0 1504 448
p 1504 512 100 1024 -1 name:$(top)park:lastState
use estates 960 375 100 0 estates#76
xform 0 1088 448
p 1088 512 100 1024 -1 name:$(top)park:stateNow
use ebis 480 375 100 0 ebis#75
xform 0 608 448
p 464 320 100 0 1 ONAM:Fault
p 608 320 100 0 1 OSV:MAJOR
p 464 352 100 0 1 ZNAM:Ok
p 608 352 100 0 1 ZSV:NO_ALARM
p 608 512 100 1024 -1 name:$(top)park:alarm
use parkParams 1920 359 100 0 parkParams#74
xform 0 2032 448
use outhier 2688 1543 100 0 FLNK
xform 0 2704 1584
use outhier 2688 1767 100 0 VAL
xform 0 2704 1808
use ecalcs 1664 711 100 0 ecalcs#66
xform 0 1808 976
p 1728 704 100 0 1 CALC:A+B
p 1792 1232 100 1024 -1 name:$(top)cmd:parkTrig
use efanouts 968 1272 100 0 efanouts#56
xform 0 1064 1424
p 960 1264 100 0 0 SELM:All
p 960 1582 100 0 -1 name:$(top)exec:parkfan
use eseqs 1688 1400 -100 0 parkseq
xform 0 1824 1648
p 1280 -500 100 0 0 DLY1:0.0
p 1776 1438 100 0 1 DLY2:1.0
p 1728 1902 100 0 -1 name:$(top)exec:parkSeq
p 1984 1818 75 0 -1 pproc(LNK1):PP
p 1984 1786 75 0 -1 pproc(LNK2):PP
p 1984 1754 75 0 -1 pproc(LNK3):PP
use bc200tr -80 -152 -100 0 frame
xform 0 1600 1152
use ecars 2312 1528 -100 0 parkC
xform 0 2448 1696
p 2384 1870 100 0 -1 name:$(top)parkC
[comments]
