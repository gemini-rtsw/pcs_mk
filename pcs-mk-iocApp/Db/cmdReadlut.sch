[schematic2]
uniq 70
[tools]
[detail]
w 968 1547 100 0 n#68 hwin.hwin#67.in 992 1536 992 1536 elongins.elongins#66.INP
w 1752 1315 100 0 n#64 hwin.hwin#65.in 1760 1312 1792 1312 ecalcs.ecalcs#59.SDIS
w 1608 1347 100 0 n#63 efanouts.efanouts#48.LNK1 1408 1264 1472 1264 1472 1344 1792 1344 ecalcs.ecalcs#59.SLNK
w 1880 1827 100 0 n#62 ecalcs.ecalcs#59.VAL 2080 1536 2112 1536 2112 1824 1696 1824 1696 1728 1792 1728 ecalcs.ecalcs#59.INPA
w 1736 1699 100 0 n#60 hwin.hwin#61.in 1728 1696 1792 1696 ecalcs.ecalcs#59.INPB
w 716 1371 100 0 n#58 ecad4.read_lut.OUTC 640 1440 720 1440 720 1312 832 1312 estringins.estringins#69.SLNK
w 792 1507 100 0 n#57 ecad4.read_lut.OUTB 640 1504 992 1504 elongins.elongins#66.SLNK
w 1752 803 100 0 n#54 hwin.hwin#53.in 1760 800 1792 800 eseqs.read_lutseq.SDIS
w 1468 1027 100 0 n#52 efanouts.efanouts#48.LNK2 1408 1232 1472 1232 1472 832 1792 832 eseqs.read_lutseq.SLNK
w 2136 1122 100 0 n#51 eseqs.read_lutseq.LNK2 2112 1120 2208 1120 2208 1152 junction
w 2184 1155 100 0 n#51 eseqs.read_lutseq.LNK1 2112 1152 2304 1152 ecars.read_lutC.IVAL
w 880 1187 100 0 n#49 ecad4.read_lut.STLK 640 1184 1168 1184 efanouts.efanouts#48.SLNK
w 1752 1123 100 0 n#36 hwin.hwin#25.in 1760 1120 1792 1120 eseqs.read_lutseq.DOL2
w 1752 1155 100 0 n#35 hwin.hwin#22.in 1760 1152 1792 1152 eseqs.read_lutseq.DOL1
s 2544 96 100 0 Andrew Johnson
s 2544 48 100 0 RGO, Cambridge
s 2768 32 100 0 PCS read_lut command
s 864 1888 100 0 Reading a LUT involves blocking disk I/O,
s 864 1856 100 0 which EPICS forbids from within a
s 864 1824 100 0 subroutine or similar record type.
s 864 1792 100 0 The non-VSM READ_LUT behaviour has been
s 864 1760 100 0 implemented using state notation code
s 864 1728 100 0 which monitors the Trig, Path and Id
s 864 1696 100 0 records and sets the CAR directly.
s 2768 96 100 0 cmdReadlut.sch
[cell use]
use estringins 832 1239 100 0 estringins#69
xform 0 960 1312
p 886 1478 100 0 0 DESC:LUT file path
p 832 1376 100 0 -1 name:$(top)cmd:read_lutPath
use hwin 1592 760 100 0 hwin#53
xform 0 1664 800
p 1664 784 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1592 1112 100 0 hwin#22
xform 0 1664 1152
p 1664 1136 100 1280 -1 val(in):$(car_busy)
use hwin 1592 1080 100 0 hwin#25
xform 0 1664 1120
p 1664 1104 100 1280 -1 val(in):$(car_idle)
use hwin 1560 1656 100 0 hwin#61
xform 0 1632 1696
p 1539 1688 100 0 -1 val(in):1
use hwin 1592 1272 100 0 hwin#65
xform 0 1664 1312
p 1664 1296 100 1280 -1 val(in):$(top)simVSM
use hwin 824 1496 100 0 hwin#67
xform 0 896 1536
p 803 1528 100 0 -1 val(in):0
use elongins 992 1431 100 0 elongins#66
xform 0 1120 1504
p 781 1705 100 0 0 DESC:LUT Identifier
p 736 1502 100 0 0 EGU:id
p 992 1568 100 0 -1 name:$(top)cmd:read_lutId
use ecalcs 1792 1255 100 0 ecalcs#59
xform 0 1936 1520
p 1888 1568 100 0 1 CALC:A+B
p 1585 1686 100 0 0 DESC:Trigger SNL code
p 1504 1406 100 0 0 EGU:counts
p 1808 1776 100 0 -1 name:$(top)cmd:read_lutTrig
use efanouts 1192 1048 100 0 efanouts#48
xform 0 1288 1200
p 1184 1358 100 0 -1 name:$(top)cmd:read_lutFan
use ecad4 344 1096 -100 0 read_lut
xform 0 480 1472
p 384 2024 100 0 0 FTVA:STRING
p 384 1992 100 0 0 FTVB:LONG
p 384 1086 100 0 1 SNAM:read_lutCAD
p 384 -1624 100 0 0 def(OUTA):0.0
p 416 1854 100 0 -1 name:$(top)read_lut
p 640 1568 75 768 -1 pproc(OUTA):NPP
p 640 1504 75 768 -1 pproc(OUTB):PP
p 640 1440 75 768 -1 pproc(OUTC):PP
use bc200tr -48 -184 -100 0 frame
xform 0 1632 1120
use eseqs 1816 744 -100 0 read_lutseq
xform 0 1952 992
p 1952 1152 100 256 1 DLY1:0.0
p 1952 1120 100 256 1 DLY2:1.0
p 1408 700 100 0 0 def(LNK1):0.0
p 1408 636 100 0 0 def(LNK2):0.0
p 1824 1230 100 0 -1 name:$(top)cmd:read_lutSeq
p 2112 1162 75 0 -1 pproc(LNK1):PP
p 2112 1130 75 0 -1 pproc(LNK2):PP
use ecars 2328 872 -100 0 read_lutC
xform 0 2464 1040
p 2384 1214 100 0 -1 name:$(top)read_lutC
[comments]
