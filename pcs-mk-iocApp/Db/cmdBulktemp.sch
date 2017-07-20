[schematic2]
uniq 20
[tools]
[detail]
w 2176 899 100 0 n#3 eseqs.eseqs#95.LNK2 1952 896 2400 896 2400 928 junction
w 872 1667 100 0 n#1 ecad8.ecad8#84.OUTD 848 1664 896 1664 hwout.hwout#103.outp
w 872 1795 100 0 n#2 ecad8.ecad8#84.OUTB 848 1792 896 1792 hwout.hwout#102.outp
w 2176 931 100 0 n#3 eseqs.eseqs#95.LNK1 1952 928 2400 928 2400 1488 junction
w 2176 1491 100 0 n#3 eseqs.bulktempseq.LNK5 1952 1488 2400 1488 2400 1616 junction
w 2176 1619 100 0 n#3 eseqs.bulktempseq.LNK1 1952 1616 2400 1616 2400 1760 2560 1760 ecars.bulktempC.IVAL
w 1264 1267 100 0 n#4 efanouts.efanouts#48.LNK2 1216 1264 1312 1264 1312 608 1632 608 eseqs.eseqs#95.SLNK
w 1624 931 100 0 n#5 eseqs.eseqs#95.DOL1 1632 928 1616 928 hwin.hwin#98.in
w 1635 579 100 0 n#6 eseqs.eseqs#95.SDIS 1632 576 1632 576 hwin.hwin#97.in
w 1488 1555 100 0 n#7 eseqs.bulktempseq.DOL3 1632 1552 1344 1552 1344 1824 848 1824 ecad8.ecad8#84.VALB
w 512 1539 100 0 n#8 hwin.hwin#76.in 496 1536 528 1536 ecad8.ecad8#84.INPF
w 1955 1523 100 0 n#9 eseqs.bulktempseq.LNK4 1952 1520 1952 1520 hwout.hwout#80.outp
w 1955 1555 100 0 n#10 eseqs.bulktempseq.LNK3 1952 1552 1952 1552 hwout.hwout#79.outp
w 1955 1587 100 0 n#11 eseqs.bulktempseq.LNK2 1952 1584 1952 1584 hwout.hwout#78.outp
w 1635 1619 100 0 n#12 hwin.hwin#28.in 1632 1616 1632 1616 eseqs.bulktempseq.DOL1
w 1635 1587 100 0 n#13 hwin.hwin#31.in 1632 1584 1632 1584 eseqs.bulktempseq.DOL2
w 1635 1491 100 0 n#14 hwin.hwin#72.in 1632 1488 1632 1488 eseqs.bulktempseq.DOL5
w 1635 1523 100 0 n#15 hwin.hwin#57.in 1632 1520 1632 1520 eseqs.bulktempseq.DOL4
w 1635 1267 100 0 n#16 hwin.hwin#52.in 1632 1264 1632 1264 eseqs.bulktempseq.SDIS
w 1424 1299 100 0 n#17 efanouts.efanouts#48.LNK1 1216 1296 1632 1296 eseqs.bulktempseq.SLNK
w 912 1219 100 0 n#18 ecad8.ecad8#84.STLK 848 1216 976 1216 efanouts.efanouts#48.SLNK
w 1642 906 -100 0 n#19 hwin.hwin#96.in 1632 896 1632 896 eseqs.eseqs#95.DOL2
s 2544 80 100 0 John MAclean
s 2784 112 100 0 File: cmdBulkTemp
s 2864 48 100 0 BULKTEMP command
s 2544 112 100 0 Andy Foster
s 2544 48 100 0 RGO, Cambridge
[cell use]
use bc200tr -48 -168 -100 0 frame
xform 0 1632 1136
use hwout 920 1624 100 0 hwout#103
xform 0 992 1664
p 992 1664 100 1536 -1 val(outp):$(top)tms:bulkOffset .PP
use hwout 920 1752 100 0 hwout#102
xform 0 992 1792
p 992 1792 100 1536 -1 val(outp):$(top)tms:selTmsDmd.B .PP
use hwout 1952 1543 100 0 hwout#78
xform 0 2048 1584
p 2048 1568 100 768 -1 val(outp):$(top)inPositionThermal .PP
use hwout 1952 1511 100 0 hwout#79
xform 0 2048 1552
p 2048 1536 100 768 -1 val(outp):$(top)positionThermal .PP
use hwout 1952 1479 100 0 hwout#80
xform 0 2048 1520
p 2048 1504 100 768 -1 val(outp):$(top)inPositionThermal .PP
use hwin 1448 888 100 0 hwin#98
xform 0 1520 928
p 1520 912 100 1280 -1 val(in):$(car_busy)
use hwin 1464 536 100 0 hwin#97
xform 0 1536 576
p 1536 560 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1440 855 100 0 hwin#96
xform 0 1536 896
p 1536 880 100 1280 -1 val(in):$(car_idle)
use hwin 1464 1480 100 0 hwin#57
xform 0 1536 1520
p 1443 1512 100 0 -1 val(in):1
use hwin 1464 1544 100 0 hwin#31
xform 0 1536 1584
p 1443 1576 100 0 -1 val(in):0
use hwin 1464 1576 100 0 hwin#28
xform 0 1536 1616
p 1536 1600 100 1280 -1 val(in):$(car_busy)
use hwin 1464 1224 100 0 hwin#52
xform 0 1536 1264
p 1536 1248 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1440 1447 100 0 hwin#72
xform 0 1536 1488
p 1536 1472 100 1280 -1 val(in):$(car_idle)
use hwin 304 1495 100 0 hwin#76
xform 0 400 1536
p 400 1520 100 1280 -1 val(in):$(top)stateThermal
use eseqs 1656 520 -100 0 eseqs#95
xform 0 1792 768
p 1248 -1380 100 0 0 DLY1:0.0
p 1744 558 100 0 1 DLY2:1.0
p 1744 558 100 0 0 DLY3:0.0
p 1664 1022 100 0 -1 name:$(top)exec:bulktempSeq
p 1952 938 75 0 -1 pproc(LNK1):PP
p 1952 906 75 0 -1 pproc(LNK2):PP
p 1952 874 75 0 -1 pproc(LNK3):PP
p 1952 842 75 0 -1 pproc(LNK4):PP
p 1952 810 75 0 -1 pproc(LNK5):PP
p 1744 526 100 0 1 DISV:0
use eseqs 1656 1208 -100 0 bulktempseq
xform 0 1792 1456
p 1248 -692 100 0 0 DLY1:0.0
p 1744 1246 100 0 0 DLY2:1.0
p 1744 1246 100 0 1 DLY3:1.0
p 1664 1710 100 0 -1 name:$(top)exec:bulktempSeqSim
p 1952 1626 75 0 -1 pproc(LNK1):PP
p 1952 1594 75 0 -1 pproc(LNK2):PP
p 1952 1562 75 0 -1 pproc(LNK3):PP
p 1952 1530 75 0 -1 pproc(LNK4):PP
p 1952 1498 75 0 -1 pproc(LNK5):PP
use ecad8 552 1128 100 0 ecad8#84
xform 0 688 1632
p 640 1120 100 1024 1 name:$(top)bulktemp
p 592 1086 100 0 1 SNAM:bulktempCAD
p 592 1054 100 0 1 FTVA:STRING
p 592 1022 100 0 1 FTVB:DOUBLE
p 592 990 100 0 1 FTVC:DOUBLE
p 592 958 100 0 1 FTVD:DOUBLE
p 592 926 100 0 1 FTVE:DOUBLE
use efanouts 1000 1080 100 0 efanouts#48
xform 0 1096 1232
p 992 1374 100 0 -1 name:$(top)exec:bulktempfan
use ecars 2584 1480 -100 0 bulktempC
xform 0 2720 1648
p 2624 1822 100 0 -1 name:$(top)bulktempC
[comments]
