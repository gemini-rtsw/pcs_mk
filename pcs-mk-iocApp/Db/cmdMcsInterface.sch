[schematic2]
uniq 71
[tools]
[detail]
w 1512 2027 100 0 n#66 hwin.hwin#65.in 1536 2016 1536 2016 ebis.ebis#14.SDIS
w 2472 1187 100 0 n#64 hwin.hwin#63.in 2496 1184 2496 1184 eais.eais#53.SDIS
w 2328 1251 100 0 n#62 ecalcs.ecalcs#48.VAL 2208 1248 2496 1248 eais.eais#53.INP
w 1560 1411 100 0 n#61 ecalcs.ecalcs#36.VAL 1248 1408 1920 1408 ecalcs.ecalcs#48.INPB
w 1896 1315 100 0 n#60 hwin.hwin#51.in 1920 1312 1920 1312 ecalcs.ecalcs#48.INPE
w 1896 1283 100 0 n#59 ecalcs.ecalcs#48.INPF 1920 1280 1920 1280 hwin.hwin#46.in
w 1896 1347 100 0 n#58 hwin.hwin#55.in 1920 1344 1920 1344 ecalcs.ecalcs#48.INPD
w 1820 1731 100 0 n#50 ecalcs.ecalcs#48.INPA 1920 1440 1824 1440 1824 2032 1792 2032 ebis.ebis#14.VAL
w 1560 1379 100 0 n#45 ecalcs.ecalcs#36.U0 1248 1376 1920 1376 ecalcs.ecalcs#48.INPC
w 888 2283 100 0 n#15 ecalcs.ecalcs#13.INPA 960 2272 864 2272 864 2240 junction
w 808 2243 100 0 n#15 eais.eais#2.VAL 704 2240 960 2240 ecalcs.ecalcs#13.INPB
w 936 1603 100 0 n#40 hwin.hwin#37.in 960 1600 960 1600 ecalcs.ecalcs#36.INPA
w 840 2211 100 0 n#29 ecalcs.ecalcs#13.INPC 960 2208 768 2208 768 2016 704 2016 embbis.embbis#26.VAL
w 424 2075 100 0 n#39 hwin.hwin#24.in 448 2064 448 2064 embbis.embbis#26.INP
w 808 1571 100 0 n#87 eais.eais#35.VAL 704 1568 960 1568 ecalcs.ecalcs#36.INPB
w 424 1619 100 0 n#83 eais.eais#35.INP 448 1616 448 1616 hwin.hwin#38.in
w 1368 2083 100 0 n#18 ecalcs.ecalcs#13.VAL 1248 2080 1536 2080 ebis.ebis#14.INP
w 430 2291 100 0 n#8 hwin.hwin#5.in 448 2288 448 2288 eais.eais#2.INP
s 2688 560 100 0 Mount Control/PCS interface
s 2432 560 100 0 RGO Cambridge
s 2432 624 100 0 Andrew Johnson
s 2656 624 100 0 cmsMcsInterface.sch
s 2416 2816 80 1536 $Id: cmdMcsInterface.sch,v 1.4 2001/09/07 22:08:51 mbec Exp $
[cell use]
use hwin 1344 1975 100 0 hwin#65
xform 0 1440 2016
p 1440 2000 100 1280 -1 val(in):$(top)simVSM
use hwin 2304 1143 100 0 hwin#63
xform 0 2400 1184
p 2400 1168 100 1280 -1 val(in):$(top)simVSM
use hwin 280 2248 100 0 hwin#5
xform 0 352 2288
p 352 2272 100 1280 -1 val(in):mc:present
use hwin 280 2024 100 0 hwin#24
xform 0 352 2064
p 352 2048 100 1280 -1 val(in):mc:elDatumL
use hwin 768 1559 100 0 hwin#37
xform 0 864 1600
p 864 1584 100 1280 -1 val(in):90.0
use hwin 256 1575 100 0 hwin#38
xform 0 352 1616
p 352 1600 100 1280 -1 val(in):mc:elCurrentPos
use hwin 1728 1239 100 0 hwin#46
xform 0 1824 1280
p 1824 1264 100 1280 -1 val(in):$(top)cmd:useMcsZa
use hwin 1728 1271 100 0 hwin#51
xform 0 1824 1312
p 1824 1296 100 1280 -1 val(in):$(top)apss:zenithAngle .PP
use hwin 1728 1303 100 0 hwin#55
xform 0 1824 1344
p 1824 1328 100 1280 -1 val(in):$(MAJOR_ALARM)
use eais 472 2184 100 0 eais#2
xform 0 576 2256
p 192 2158 100 0 0 PINI:YES
p 448 2336 100 0 -1 name:$(top)mcs:present
use eais 448 1511 100 0 eais#35
xform 0 576 1584
p 237 1657 100 0 0 DESC:Current Elevation, from MCS
p 448 1504 100 0 1 EGU:Degrees
p 448 1440 100 0 1 HIGH:92.73
p 608 1440 100 0 1 HSV:MAJOR
p 448 1472 100 0 1 LOW:  0.00
p 608 1472 100 0 1 LSV:MAJOR
p 192 1422 100 0 0 PREC:2
p 448 1408 100 0 1 SIMS:MINOR
p 608 1408 100 0 1 SIOL:90.0
p 576 1648 100 1024 -1 name:$(top)mcs:elevCurrent
use eais 2496 1143 100 0 eais#53
xform 0 2624 1216
p 2560 1088 100 0 1 EGU:Degrees
p 2688 1056 100 0 1 HOPR:90.0
p 2560 1056 100 0 1 LOPR:0.0
p 2560 1024 100 0 1 PREC:2
p 2560 1120 100 0 1 SCAN:1 second
p 2560 992 100 0 1 SIMS:MINOR
p 2624 1280 100 1024 -1 name:$(top)zenithAngle
p 2496 1248 75 1280 -1 palrm(INP):MS
p 2464 1248 75 1280 -1 pproc(INP):PP
use ecalcs 984 1800 100 0 ecalcs#13
xform 0 1104 2064
p 960 1792 100 0 1 CALC:(A#B)&&C
p 960 2320 100 0 -1 name:$(top)mcs:working
p 928 2240 75 1280 -1 pproc(INPB):PP
p 928 2208 75 1280 -1 pproc(INPC):PP
use ecalcs 960 1127 100 0 ecalcs#36
xform 0 1104 1392
p 960 1120 100 0 1 CALC:A-B
p 753 1558 100 0 0 DESC:Convert Elevation to Zenith Angle
p 960 1088 100 0 1 EGU:Degrees
p 1120 960 100 0 1 HHSV:MAJOR
p 960 992 100 0 1 HIGH:78.463
p 960 960 100 0 1 HIHI:90.00
p 928 1502 100 0 0 HOPR:90.0
p 1120 992 100 0 1 HSV:MINOR
p 1120 1056 100 0 1 LLSV:MAJOR
p 960 1056 100 0 1 LOLO:-2.73
p 928 1470 100 0 0 LOPR:0
p 960 1024 100 0 1 LOW: -0.01
p 1120 1024 100 0 1 LSV:MINOR
p 672 1246 100 0 0 PREC:2
p 1088 1632 100 1024 -1 name:$(top)mcs:zenithAngle
p 960 1568 75 1280 -1 palrm(INPB):MS
p 928 1568 75 1280 -1 pproc(INPB):PP
p 1216 1376 100 1024 -1 username(U0):SEVR
use ecalcs 1920 967 100 0 ecalcs#48
xform 0 2064 1232
p 1920 960 100 0 1 CALC:A&&F&&(C#D)?B:E
p 2048 1472 100 1024 -1 name:$(top)mcs:selectZa
p 1920 1440 75 1280 -1 palrm(INPA):MS
p 1920 1408 75 1280 -1 palrm(INPB):MS
p 1888 1408 75 1280 -1 pproc(INPB):PP
p 1888 1312 75 1280 -1 pproc(INPE):PP
use embbis 448 1959 100 0 embbis#26
xform 0 576 2032
p 478 2248 100 0 0 DTYP:Raw Soft Channel
p 480 1920 100 0 1 ONST:DATUMED
p 384 2046 100 0 0 ONVL:1
p 480 1856 100 0 1 THST:MOVING
p 384 1982 100 0 0 THVL:1
p 480 1888 100 0 1 TWST:STATIONARY
p 384 2014 100 0 0 TWVL:1
p 480 1952 100 0 1 ZRST:NOT DATUMED
p 576 2096 100 1024 -1 name:$(top)mcs:elevStatus
use bc200tr -160 344 -100 0 frame
xform 0 1520 1648
use ebis 1560 1976 100 0 ebis#14
xform 0 1664 2048
p 1600 1936 100 0 1 ONAM:YES
p 1600 1904 100 0 1 SCAN:2 second
p 1600 1872 100 0 1 SIMS:MINOR
p 1600 1968 100 0 1 ZNAM:NO
p 1664 2112 100 1024 -1 name:$(top)mcsZaAvailable
p 1504 2080 75 1280 -1 pproc(INP):PP
[comments]
