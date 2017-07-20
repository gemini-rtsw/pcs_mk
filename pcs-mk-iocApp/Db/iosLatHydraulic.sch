[schematic2]
uniq 25
[tools]
[detail]
w 2276 1467 100 2 n#24 hwin.hwin#23.in 2272 1472 2272 1472 ecalcs.LNBmodes.INPH
w 2276 1499 100 2 n#22 hwin.hwin#21.in 2272 1504 2272 1504 ecalcs.LNBmodes.INPG
w 2276 1531 100 2 n#20 hwin.hwin#19.in 2272 1536 2272 1536 ecalcs.LNBmodes.INPF
w 2276 1563 100 2 n#18 hwin.hwin#17.in 2272 1568 2272 1568 ecalcs.LNBmodes.INPE
w 2276 1595 100 2 n#16 hwin.hwin#15.in 2272 1600 2272 1600 ecalcs.LNBmodes.INPD
w 2276 1627 100 2 n#14 hwin.hwin#13.in 2272 1632 2272 1632 ecalcs.LNBmodes.INPC
w 2276 1659 100 2 n#12 hwin.hwin#11.in 2272 1664 2272 1664 ecalcs.LNBmodes.INPB
w 2276 1691 100 2 n#10 hwin.hwin#9.in 2272 1696 2272 1696 ecalcs.LNBmodes.INPA
s 2704 256 100 0 John Maclean
s 2704 192 100 0 RGO Cambridge
s 2944 256 100 0 File: iosLatHydraulic
s 2944 192 100 0 Lateral Load Cells
[cell use]
use hwin 2080 1431 100 0 hwin#23
xform 0 2176 1472
p 2176 1472 100 2048 -1 val(in):$(top)LNB034:mode
use hwin 2080 1463 100 0 hwin#21
xform 0 2176 1504
p 2176 1504 100 2048 -1 val(in):$(top)LNB029:mode
use hwin 2080 1495 100 0 hwin#19
xform 0 2176 1536
p 2176 1536 100 2048 -1 val(in):$(top)LNB026:mode
use hwin 2080 1527 100 0 hwin#17
xform 0 2176 1568
p 2176 1568 100 2048 -1 val(in):$(top)LNB021:mode
use hwin 2080 1559 100 0 hwin#15
xform 0 2176 1600
p 2176 1600 100 2048 -1 val(in):$(top)LNB016:mode
use hwin 2080 1591 100 0 hwin#13
xform 0 2176 1632
p 2176 1632 100 2048 -1 val(in):$(top)LNB011:mode
use hwin 2080 1623 100 0 hwin#11
xform 0 2176 1664
p 2176 1664 100 2048 -1 val(in):$(top)LNB008:mode
use hwin 2080 1655 100 0 hwin#9
xform 0 2176 1696
p 2176 1696 100 2048 -1 val(in):$(top)LNB003:mode
use ecalcs 2496 1696 100 0 LNBmodes
xform 0 2416 1488
p 2416 1296 100 0 1 CALC:A+B+C+D+E+F+G+H
p 2416 1696 100 0 -1 PV:$(top)
p 2432 1264 100 0 1 SCAN:1 second
use iosLNB 696 1864 100 0 iosLNB#0
xform 0 800 2016
p 692 2078 100 256 -1 seta:box 003
use iosLNB 696 1320 100 0 iosLNB#1
xform 0 800 1472
p 692 1534 100 256 -1 seta:box 008
p 656 1502 100 0 -1 setb:elem1 9
p 656 1470 100 0 -1 setc:elem2 10
p 656 1438 100 0 -1 setd:elem3 11
p 656 1406 100 0 -1 sete:elem4 12
p 656 1374 100 0 -1 setf:elem5 13
p 656 1342 100 0 -1 setg:elem6 14
p 656 1310 100 0 -1 seth:elem7 15
p 656 1278 100 0 -1 seti:elem8 16
use iosLNB 696 776 100 0 iosLNB#2
xform 0 800 928
p 692 990 100 256 -1 seta:box 011
p 656 958 100 0 -1 setb:elem1 17
p 656 926 100 0 -1 setc:elem2 18
p 656 894 100 0 -1 setd:elem3 19
p 656 862 100 0 -1 sete:elem4 20
p 656 830 100 0 -1 setf:elem5 21
p 656 798 100 0 -1 setg:elem6 22
p 656 766 100 0 -1 seth:elem7 23
p 656 734 100 0 -1 seti:elem8 24
use iosLNB 696 232 100 0 iosLNB#3
xform 0 800 384
p 692 446 100 256 -1 seta:box 016
p 656 414 100 0 -1 setb:elem1 25
p 656 382 100 0 -1 setc:elem2 26
p 656 350 100 0 -1 setd:elem3 27
p 656 318 100 0 -1 sete:elem4 28
p 656 286 100 0 -1 setf:elem5 29
p 656 254 100 0 -1 setg:elem6 30
p 656 222 100 0 -1 seth:elem7 31
p 656 190 100 0 -1 seti:elem8 32
use iosLNB 1320 232 100 0 iosLNB#4
xform 0 1424 384
p 1316 446 100 256 -1 seta:box 034
p 1280 414 100 0 -1 setb:elem1 57
p 1280 382 100 0 -1 setc:elem2 58
p 1280 350 100 0 -1 setd:elem3 59
p 1280 318 100 0 -1 sete:elem4 60
p 1280 286 100 0 -1 setf:elem5 61
p 1280 254 100 0 -1 setg:elem6 62
p 1280 222 100 0 -1 seth:elem7 63
p 1280 190 100 0 -1 seti:elem8 64
use iosLNB 1320 776 100 0 iosLNB#5
xform 0 1424 928
p 1316 990 100 256 -1 seta:box 029
p 1280 958 100 0 -1 setb:elem1 49
p 1280 926 100 0 -1 setc:elem2 50
p 1280 894 100 0 -1 setd:elem3 51
p 1280 862 100 0 -1 sete:elem4 52
p 1280 830 100 0 -1 setf:elem5 53
p 1280 798 100 0 -1 setg:elem6 54
p 1280 766 100 0 -1 seth:elem7 55
p 1280 734 100 0 -1 seti:elem8 56
use iosLNB 1320 1320 100 0 iosLNB#6
xform 0 1424 1472
p 1316 1534 100 256 -1 seta:box 026
p 1280 1502 100 0 -1 setb:elem1 41
p 1280 1470 100 0 -1 setc:elem2 42
p 1280 1438 100 0 -1 setd:elem3 43
p 1280 1406 100 0 -1 sete:elem4 44
p 1280 1374 100 0 -1 setf:elem5 45
p 1280 1342 100 0 -1 setg:elem6 46
p 1280 1310 100 0 -1 seth:elem7 47
p 1280 1278 100 0 -1 seti:elem8 48
use iosLNB 1320 1864 100 0 iosLNB#7
xform 0 1424 2016
p 1316 2078 100 256 -1 seta:box 021
p 1280 2046 100 0 -1 setb:elem1 33
p 1280 2014 100 0 -1 setc:elem2 34
p 1280 1982 100 0 -1 setd:elem3 35
p 1280 1950 100 0 -1 sete:elem4 36
p 1280 1918 100 0 -1 setf:elem5 37
p 1280 1886 100 0 -1 setg:elem6 38
p 1280 1854 100 0 -1 seth:elem7 39
p 1280 1822 100 0 -1 seti:elem8 40
use bc200tr 112 -24 -100 0 frame
xform 0 1792 1280
[comments]
