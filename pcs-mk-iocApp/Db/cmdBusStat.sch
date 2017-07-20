[schematic2]
uniq 33
[tools]
[detail]
w 2968 1346 100 0 n#32 ecalcs.ecalcs#28.VAL 2912 1344 3072 1344 outhier.VAL.p
w 2488 1154 100 0 n#31 embbis.embbis#8.FLNK 2400 1152 2624 1152 ecalcs.ecalcs#28.SLNK
w 2466 1352 100 0 n#30 embbis.embbis#8.VAL 2400 1120 2464 1120 2464 1536 2624 1536 ecalcs.ecalcs#28.INPA
w 1920 1202 100 0 n#25 ecalcs.ecalcs#4.FLNK 1872 1200 2016 1200 2016 1136 2144 1136 embbis.embbis#8.SLNK
w 1474 1344 100 0 n#24 ebis.ebis#18.FLNK 976 1664 1472 1664 1472 976 1584 976 ecalcs.ecalcs#4.SLNK
w 1120 1634 100 0 n#23 ebis.ebis#18.VAL 976 1632 1312 1632 1312 1360 1584 1360 ecalcs.ecalcs#4.INPA
w 1360 1330 100 0 n#22 ebis.ebis#15.VAL 976 1216 1184 1216 1184 1328 1584 1328 ecalcs.ecalcs#4.INPB
w 776 1346 100 0 n#21 ebis.ebis#15.FLNK 976 1248 1024 1248 1024 1344 576 1344 576 1648 720 1648 ebis.ebis#18.SLNK
w 776 930 100 0 n#20 ebis.ebis#1.FLNK 960 832 1024 832 1024 928 576 928 576 1232 720 1232 ebis.ebis#15.SLNK
w 622 1682 100 0 n#19 hwin.hwin#17.in 560 1680 720 1680 ebis.ebis#18.INP
w 622 1266 100 0 n#14 hwin.hwin#16.in 560 1264 720 1264 ebis.ebis#15.INP
w 456 594 100 0 n#13 inhier.SLNK.P 368 592 592 592 592 816 704 816 ebis.ebis#1.SLNK
w 1314 1072 100 0 n#11 ebis.ebis#1.VAL 960 800 1312 800 1312 1296 1584 1296 ecalcs.ecalcs#4.INPC
w 1990 1170 100 0 n#9 ecalcs.ecalcs#4.VAL 1872 1168 2144 1168 embbis.embbis#8.INP
w 606 850 100 0 n#3 hwin.hwin#2.in 544 848 704 848 ebis.ebis#1.INP
s 2560 208 100 0 John Maclean
s 2560 144 100 0 RGO Cambridge
s 2800 208 100 0 File: cmdBusStat.sch
s 2784 144 100 0 One CAN Bus status
[cell use]
use ecalcs 2648 1064 100 0 ecalcs#28
xform 0 2768 1328
p 2784 1134 100 0 1 CALC:A=4?2:A=2?2:A=1?1:0
p 2736 1056 100 1024 1 name:$(top)exec:$(bus):healthStat
p 2624 1536 75 1280 -1 palrm(INPA):MS
use ecalcs 1608 888 100 0 ecalcs#4
xform 0 1728 1152
p 1696 880 100 1024 1 name:$(top)exec:$(bus):calc
p 1584 862 100 0 1 CALC:C?4:B?2:A?1:0
p 1584 1296 75 1280 -1 palrm(INPC):MS
use inhier 376 552 100 0 SLNK
xform 0 368 592
use outhier 3064 1304 100 0 VAL
xform 0 3056 1344
use ebis 744 1576 100 0 ebis#18
xform 0 848 1648
p 832 1568 100 1024 1 name:$(top)exec:$(bus):busOverrun
p 768 1534 100 0 1 DTYP:Tip810
p 768 1470 100 0 1 ONAM:Bus Overrun
p 768 1502 100 0 1 ZNAM:OK
p 768 1438 100 0 1 SIML:$(top)simFull
p 768 1406 100 0 1 SIOL:$(top)exec:busOverrunSim
use ebis 744 1160 100 0 ebis#15
xform 0 848 1232
p 832 1152 100 1024 1 name:$(top)exec:$(bus):busError
p 768 1118 100 0 1 DTYP:Tip810
p 768 1054 100 0 1 ONAM:Bus Error
p 768 1086 100 0 1 ZNAM:OK
p 768 1022 100 0 1 SIML:$(top)simFull
p 768 990 100 0 1 SIOL:$(top)exec:busErrorSim
use ebis 728 744 100 0 ebis#1
xform 0 832 816
p 816 736 100 1024 1 name:$(top)exec:$(bus):busOff
p 752 702 100 0 1 DTYP:Tip810
p 752 638 100 0 1 ONAM:Bus off error
p 752 670 100 0 1 ZNAM:OK
p 752 606 100 0 1 SIML:$(top)simFull
p 752 574 100 0 1 SIOL:$(top)exec:busOffSim
use hwin 392 1640 100 0 hwin#17
xform 0 464 1680
p 288 1630 100 0 -1 val(in):@$(bus)/DATA_OVERRUN
use hwin 392 1224 100 0 hwin#16
xform 0 464 1264
p 288 1214 100 0 -1 val(in):@$(bus)/BUS_ERROR
use hwin 376 808 100 0 hwin#2
xform 0 448 848
p 272 798 100 0 -1 val(in):@$(bus)/BUS_OFF
use embbis 2168 1064 100 0 embbis#8
xform 0 2272 1136
p 2256 1056 100 1024 1 name:$(top)exec:$(bus):status
p 2176 1022 100 0 1 ZRVL:0
p 2288 1022 100 0 1 ZRST:OK
p 2624 1022 100 0 1 ZRSV:NO_ALARM
p 2176 990 100 0 1 ONVL:1
p 2288 990 100 0 1 ONST:Overrun error
p 2624 990 100 0 1 ONSV:MINOR
p 2176 958 100 0 1 TWVL:2
p 2288 958 100 0 1 TWST:Bus error
p 2176 926 100 0 1 THVL:0
p 2288 926 100 0 1 THST:
p 2624 926 100 0 1 THSV:MINOR
p 2624 958 100 0 1 TWSV:MINOR
p 2176 894 100 0 0 FFVL:0
p 2176 894 100 0 1 FRVL:4
p 2288 894 100 0 1 FRST:Bus Off Error
p 2624 894 100 0 1 FRSV:MAJOR
p 2176 862 100 0 1 FVVL:0
p 2288 862 100 0 1 FVST:
p 2624 862 100 0 1 FVSV:MAJOR
p 2176 830 100 0 1 SXVL:0
p 2288 830 100 0 1 SXST:
p 2624 830 100 0 1 SXSV:MAJOR
p 2176 798 100 0 1 SVVL:0
p 2288 798 100 0 1 SVST:
p 2624 798 100 0 1 SVSV:MAJOR
p 2144 1168 75 1280 -1 palrm(INP):MS
use bc200tr -32 -72 -100 0 frame
xform 0 1648 1232
[comments]
