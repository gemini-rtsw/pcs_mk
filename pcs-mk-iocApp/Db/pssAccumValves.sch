[schematic2]
uniq 181
[tools]
[detail]
w 1746 1538 100 0 n#180 eseqs.eseqs#117.LNK1 1696 1536 1856 1536 1856 1824 2208 1824 ebos.ebos#160.SLNK
w 1954 878 100 0 n#178 eseqs.eseqs#117.LNK6 1696 1376 1952 1376 1952 320 2208 320 ebos.ebos#172.SLNK
w 1266 1378 100 0 n#129 eseqs.eseqs#117.DOL6 1376 1376 1216 1376 junction
w 1266 1410 100 0 n#129 eseqs.eseqs#117.DOL5 1376 1408 1216 1408 junction
w 1266 1442 100 0 n#129 junction 1216 1440 1376 1440 eseqs.eseqs#117.DOL4
w 1266 1474 100 0 n#129 eseqs.eseqs#117.DOL3 1376 1472 1216 1472 junction
w 1266 1506 100 0 n#129 junction 1216 1504 1376 1504 eseqs.eseqs#117.DOL2
w 1218 1390 100 0 n#129 ebos.ebos#0.VAL 1008 1184 1216 1184 1216 1536 1376 1536 eseqs.eseqs#117.DOL1
w 2020 1054 100 0 n#177 eseqs.eseqs#117.LNK5 1696 1408 2016 1408 2016 640 2208 640 ebos.ebos#171.SLNK
w 2084 1214 100 0 n#176 eseqs.eseqs#117.LNK4 1696 1440 2080 1440 2080 928 2208 928 ebos.ebos#168.SLNK
w 1890 1476 100 0 n#175 eseqs.eseqs#117.LNK3 1696 1472 2144 1472 2144 1248 2208 1248 ebos.ebos#167.SLNK
w 1858 1508 100 0 n#174 eseqs.eseqs#117.LNK2 1696 1504 2080 1504 2080 1536 2208 1536 ebos.ebos#164.SLNK
w 2482 290 100 0 n#173 ebos.ebos#172.OUT 2464 288 2560 288 hwout.hwout#20.outp
w 2482 610 100 0 n#170 ebos.ebos#171.OUT 2464 608 2560 608 hwout.hwout#19.outp
w 2482 898 100 0 n#169 ebos.ebos#168.OUT 2464 896 2560 896 hwout.hwout#18.outp
w 2482 1218 100 0 n#166 ebos.ebos#167.OUT 2464 1216 2560 1216 hwout.hwout#17.outp
w 2482 1506 100 0 n#165 ebos.ebos#164.OUT 2464 1504 2560 1504 hwout.hwout#16.outp
w 2482 1794 100 0 n#162 ebos.ebos#160.OUT 2464 1792 2560 1792 hwout.hwout#4.outp
w 1162 1218 100 0 n#128 ebos.ebos#0.FLNK 1008 1216 1376 1216 eseqs.eseqs#117.SLNK
s 3232 16 100 0 Control of PSS solenoid valve groups
s 3024 16 100 0 RGO Cambridge
s 3024 80 100 0 John Maclean
s 3200 272 100 0 Valve Nr 6 X Definer Acc
s 3200 592 100 0 Valve Nr 5 -X Lat Acc
s 3200 880 100 0 Valve Nr 4 +X Lat Acc
s 3200 1200 100 0 Valve Nr 3 Ax Acc Z3
s 3200 1488 100 0 Valve Nr 2 Ax Acc Z2
s 3200 1776 100 0 Valve Nr 1 Ax Acc Z1
s 3328 80 100 0 pssAccumValves
s 3248 80 100 0 File:
[cell use]
use ebos 2232 232 100 0 ebos#172
xform 0 2336 320
p 2272 158 100 0 1 ONAM:Close
p 2448 158 100 0 1 OSV:MINOR
p 2272 190 100 0 1 ZNAM:Open
p 2320 224 100 1024 1 name:$(top)pss:fill:accum6
use ebos 2232 552 100 0 ebos#171
xform 0 2336 640
p 2272 478 100 0 1 ONAM:Close
p 2448 478 100 0 1 OSV:MINOR
p 2272 510 100 0 1 ZNAM:Open
p 2320 544 100 1024 1 name:$(top)pss:fill:accum5
use ebos 2232 840 100 0 ebos#168
xform 0 2336 928
p 2272 766 100 0 1 ONAM:Close
p 2448 766 100 0 1 OSV:MINOR
p 2272 798 100 0 1 ZNAM:Open
p 2320 832 100 1024 1 name:$(top)pss:fill:accum4
use ebos 2232 1160 100 0 ebos#167
xform 0 2336 1248
p 2272 1086 100 0 1 ONAM:Close
p 2448 1086 100 0 1 OSV:MINOR
p 2272 1118 100 0 1 ZNAM:Open
p 2320 1152 100 1024 1 name:$(top)pss:fill:accum3
use ebos 2232 1448 100 0 ebos#164
xform 0 2336 1536
p 2272 1374 100 0 1 ONAM:Close
p 2448 1374 100 0 1 OSV:MINOR
p 2272 1406 100 0 1 ZNAM:Open
p 2320 1440 100 1024 1 name:$(top)pss:fill:accum2
use ebos 2232 1736 100 0 ebos#160
xform 0 2336 1824
p 2272 1662 100 0 1 ONAM:Close
p 2448 1662 100 0 1 OSV:MINOR
p 2272 1694 100 0 1 ZNAM:Open
p 2320 1728 100 1024 1 name:$(top)pss:fill:accum1
use ebos 776 1096 100 0 ebos#0
xform 0 880 1184
p 816 1054 100 0 1 ONAM:OFF-LINE
p 1040 1054 100 0 1 OSV:MINOR
p 816 1086 100 0 1 ZNAM:ON-LINE
p 768 1262 100 0 1 name:$(top)pss:accumulatorValves
use bc200tr 432 -200 -100 0 frame
xform 0 2112 1104
use hwout 2584 248 100 0 hwout#20
xform 0 2656 288
p 2784 270 100 0 -1 val(outp):$(top)ANB090:binOut1.VAL .PP .NMS
use hwout 2584 568 100 0 hwout#19
xform 0 2656 608
p 2784 590 100 0 -1 val(outp):$(top)ANB116:binOut1.VAL .PP .NMS
use hwout 2584 856 100 0 hwout#18
xform 0 2656 896
p 2784 878 100 0 -1 val(outp):$(top)ANB087:binOut1.VAL .PP .NMS
use hwout 2584 1176 100 0 hwout#17
xform 0 2656 1216
p 2784 1198 100 0 -1 val(outp):$(top)ANB092:binOut1.VAL .PP .NMS
use hwout 2584 1464 100 0 hwout#16
xform 0 2656 1504
p 2784 1486 100 0 -1 val(outp):$(top)ANB117:binOut1.VAL .PP .NMS
use hwout 2584 1752 100 0 hwout#4
xform 0 2656 1792
p 2784 1774 100 0 -1 val(outp):$(top)ANB113:binOut1.VAL .PP .NMS
use eseqs 1400 1128 100 0 eseqs#117
xform 0 1536 1376
p 1408 1598 100 0 1 name:$(top)accumIsolateSeq
p 1712 1536 75 1024 -1 pproc(LNK1):PP
p 1712 1504 75 1024 -1 pproc(LNK2):PP
p 1712 1472 75 1024 -1 pproc(LNK3):PP
p 1712 1440 75 1024 -1 pproc(LNK4):PP
p 1712 1408 75 1024 -1 pproc(LNK5):PP
p 1712 1376 75 1024 -1 pproc(LNK6):PP
[comments]
