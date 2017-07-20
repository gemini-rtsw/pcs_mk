[schematic2]
uniq 45
[tools]
[detail]
w 984 1611 100 0 FLNK eais.eais#3.FLNK 896 1536 960 1536 960 1600 1056 1600 outhier.FLNK.p
w 552 1531 100 0 SLNK eais.eais#3.SLNK 640 1520 512 1520 512 1440 400 1440 inhier.SLNK.P
w 2344 1794 100 0 n#41 hwin.hwin#39.in 2336 1792 2400 1792 ecalcs.ecalcs#30.INPH
w 2084 1320 100 0 n#36 ecalcs.ecalcs#25.VAL 1984 704 2080 704 2080 1888 2400 1888 ecalcs.ecalcs#30.INPE
w 2020 1640 100 0 n#35 ecalcs.ecalcs#17.VAL 1984 1312 2016 1312 2016 1920 2400 1920 ecalcs.ecalcs#30.INPD
w 1384 2210 100 0 n#38 eais.eais#0.FLNK 896 2208 1920 2208 1920 1632 2400 1632 ecalcs.ecalcs#30.SLNK
w 1512 2178 100 0 n#37 eais.eais#0.VAL 896 2176 2176 2176 2176 2016 2400 2016 ecalcs.ecalcs#30.INPA
w 2344 1954 100 0 n#34 hwin.hwin#32.in 2336 1952 2400 1952 ecalcs.ecalcs#30.INPC
w 2344 1986 100 0 n#33 hwin.hwin#31.in 2336 1984 2400 1984 ecalcs.ecalcs#30.INPB
w 1576 642 100 0 n#29 hwin.hwin#27.in 1568 640 1696 640 ecalcs.ecalcs#25.INPI
w 1576 610 100 0 n#28 hwin.hwin#26.in 1568 608 1696 608 ecalcs.ecalcs#25.INPJ
w 1400 1474 100 0 n#19 eais.eais#6.VAL 896 1120 1152 1120 1152 1472 1696 1472 ecalcs.ecalcs#17.INPB
w 1400 898 100 0 n#19 junction 1152 1120 1152 896 1696 896 ecalcs.ecalcs#25.INPA
w 1640 1250 100 0 n#24 hwin.hwin#21.in 1632 1248 1696 1248 ecalcs.ecalcs#17.INPI
w 1640 1218 100 0 n#23 hwin.hwin#20.in 1632 1216 1696 1216 ecalcs.ecalcs#17.INPJ
w 1272 1506 100 0 n#18 eais.eais#3.VAL 896 1504 1696 1504 ecalcs.ecalcs#17.INPA
w 808 1794 100 0 n#16 eaos.eaos#12.OUT 800 1792 864 1792 hwout.hwout#15.outp
w 488 1794 100 0 n#14 hwin.hwin#13.in 480 1792 544 1792 eaos.eaos#12.SDIS
w 590 786 100 0 n#11 hwin.hwin#10.in 576 784 640 784 eais.eais#9.INP
w 590 1170 100 0 n#8 hwin.hwin#7.in 576 1168 640 1168 eais.eais#6.INP
w 590 1554 100 0 n#5 hwin.hwin#4.in 576 1552 640 1552 eais.eais#3.INP
w 590 2226 100 0 n#2 hwin.hwin#1.in 576 2224 640 2224 eais.eais#0.INP
s 1184 1280 100 0 Full raw range for simulation purposes
s 2720 128 100 0 One strain gauge input channel
s 2752 192 100 0 File: iosSgbChannel.sch
s 2496 128 100 0 RGO Cambridge
s 2496 192 100 0 John Maclean
s 1968 1968 100 0 EGUF
s 1968 1936 100 0 EGUL
s 2144 1760 100 0 Gauge Factor
[cell use]
use outhier 1024 1559 100 0 FLNK
xform 0 1040 1600
use inhier 384 1399 100 0 SLNK
xform 0 400 1440
use hwin 408 2184 100 0 hwin#1
xform 0 480 2224
p 112 2206 100 0 -1 val(in):CAN#SGB$(box)SG$(chan)
use hwin 408 1512 100 0 hwin#4
xform 0 480 1552
p 16 1534 100 0 -1 val(in):CAN#SGB$(box)Sg$(chan)Cal+fsd
use hwin 408 1128 100 0 hwin#7
xform 0 480 1168
p 16 1150 100 0 -1 val(in):CAN#SGB$(box)Sg$(chan)Cal-fsd
use hwin 408 744 100 0 hwin#10
xform 0 480 784
p 16 766 100 0 -1 val(in):CAN#SGB$(box)Sg$(chan)CalZero
use hwin 312 1752 100 0 hwin#13
xform 0 384 1792
p 112 1774 100 0 -1 val(in):$(top)simFull
use hwin 1464 1176 100 0 hwin#20
xform 0 1536 1216
p 1280 1198 100 0 -1 val(in):$(top)simFull
use hwin 1464 1208 100 0 hwin#21
xform 0 1536 1248
p 1360 1230 100 0 -1 val(in):16383
use hwin 1400 568 100 0 hwin#26
xform 0 1472 608
p 1216 590 100 0 -1 val(in):$(top)simFull
use hwin 1400 600 100 0 hwin#27
xform 0 1472 640
p 1392 622 100 0 -1 val(in):0
use hwin 2168 1944 100 0 hwin#31
xform 0 2240 1984
p 2064 1966 100 0 -1 val(in):86800
use hwin 2168 1912 100 0 hwin#32
xform 0 2240 1952
p 2048 1934 100 0 -1 val(in):-86800
use hwin 2168 1752 100 0 hwin#39
xform 0 2240 1792
p 2160 1790 100 0 -1 val(in):1
use ecalcs 1720 1032 100 0 ecalcs#17
xform 0 1840 1296
p 1664 990 100 0 1 CALC:J=0?A-B:I
p 1808 1024 100 1024 1 name:$(top)SGB$(box):chan$(chan):calcRawRange
use ecalcs 1720 424 100 0 ecalcs#25
xform 0 1840 688
p 1712 382 100 0 1 CALC:J=0?0-A:I
p 1808 416 100 1024 1 name:$(top)SGB$(box):chan$(chan)CalcRoff
use ecalcs 2424 1544 100 0 ecalcs#30
xform 0 2544 1808
p 2400 1470 100 0 1 CALC:(((B-C)/D)*(A+E)+C)*H
p 2400 1438 100 0 1 EGU:N/cm^2
p 2400 1406 100 0 1 HOPR:90000
p 2400 1374 100 0 1 LOPR:-90000
p 2400 1502 100 0 1 PREC:2
p 2512 1536 100 1024 1 name:$(top)SGB$(box):chan$(chan)CalcStrain
p 2368 1920 75 1280 -1 pproc(INPD):PP
p 2368 1888 75 1280 -1 pproc(INPE):PP
use hwout 888 1752 100 0 hwout#15
xform 0 960 1792
p 1072 1774 100 0 -1 val(outp):$(top)SGB$(box):sgIn$(chan).PROC
use eaos 568 1736 100 0 eaos#12
xform 0 672 1824
p 592 1678 100 0 1 DISV:0
p 592 1710 100 0 1 SCAN:1 second
p 656 1728 100 1024 1 name:$(top)SGB$(box):chan$(chan)SimProc
use eais 664 2120 100 0 eais#0
xform 0 768 2192
p 704 2078 100 0 1 DTYP:CANbus
p 704 2014 100 0 1 LINR:NO CONVERSION
p 704 2046 100 0 1 SCAN:I/O Intr
p 704 1950 100 0 1 SIML:$(top)simFull
p 704 1982 100 0 1 SIOL:$(top)css:simStrain
p 752 2112 100 1024 1 name:$(top)SGB$(box):sgIn$(chan)
use eais 664 1448 100 0 eais#3
xform 0 768 1520
p 704 1406 100 0 1 DTYP:CANbus
p 704 1342 100 0 1 LINR:NO CONVERSION
p 704 1374 100 0 1 SCAN:Passive
p 752 1440 100 1024 1 name:$(top)SGB$(box):sg$(chan):+fsd
use eais 664 1064 100 0 eais#6
xform 0 768 1136
p 704 1022 100 0 1 DTYP:CANbus
p 704 958 100 0 1 LINR:NO CONVERSION
p 704 990 100 0 1 SCAN:I/O Intr
p 752 1056 100 1024 1 name:$(top)SGB$(box):sg$(chan):-fsd
use eais 664 680 100 0 eais#9
xform 0 768 752
p 704 638 100 0 1 DTYP:CANbus
p 704 574 100 0 1 LINR:NO CONVERSION
p 704 606 100 0 1 SCAN:I/O Intr
p 752 672 100 1024 1 name:$(top)SGB$(box):sg$(chan):Zero
use bc200tr -96 -88 -100 0 frame
xform 0 1584 1216
[comments]
