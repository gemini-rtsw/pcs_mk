[schematic2]
uniq 99
[tools]
[detail]
w 2120 2011 100 0 n#98 ecalcs.ecalcs#92.VAL 1824 1936 2016 1936 2016 2000 2272 2000 embbos.embbos#20.DOL
w 2024 1979 100 0 n#97 ecalcs.ecalcs#92.FLNK 1824 1968 2272 1968 embbos.embbos#20.SLNK
w 1540 2091 100 2 n#96 hwin.hwin#95.in 1536 2096 1536 2096 ecalcs.ecalcs#92.INPB
w 1540 2123 100 2 n#94 hwin.hwin#93.in 1536 2128 1536 2128 ecalcs.ecalcs#92.INPA
w 1192 971 100 0 n#91 hwin.hwin#90.in 1216 960 1216 960 ecalcs.ecalcs#87.INPB
w 1192 1003 100 0 n#89 hwin.hwin#88.in 1216 992 1216 992 ecalcs.ecalcs#87.INPA
w 2264 1547 100 0 n#86 hwin.hwin#85.in 2288 1536 2288 1536 embbos.embbos#84.DOL
w 264 155 100 0 n#83 hwin.hwin#82.in 288 144 288 144 cmdGisInput.cmdGisInput#34.eventNum
w 264 523 100 0 n#81 hwin.hwin#80.in 288 512 288 512 cmdGisInput.cmdGisInput#37.eventNum
w 264 891 100 0 n#79 hwin.hwin#78.in 288 880 288 880 cmdGisInput.cmdGisInput#35.eventNum
w 264 1259 100 0 n#77 hwin.hwin#76.in 288 1248 288 1248 cmdGisInput.cmdGisInput#36.eventNum
w 264 1627 100 0 n#75 hwin.hwin#74.in 288 1616 288 1616 cmdGisInput.cmdGisInput#38.eventNum
w 264 1995 100 0 n#73 hwin.hwin#72.in 288 1984 288 1984 cmdGisInput.cmdGisInput#33.eventNum
w 264 1659 100 0 n#71 hwin.hwin#17.in 288 1648 288 1648 cmdGisInput.cmdGisInput#38.Signal
w 264 555 100 0 n#70 hwin.hwin#14.in 288 544 288 544 cmdGisInput.cmdGisInput#37.Signal
w 264 923 100 0 n#69 hwin.hwin#11.in 288 912 288 912 cmdGisInput.cmdGisInput#35.Signal
w 264 1291 100 0 n#68 hwin.hwin#8.in 288 1280 288 1280 cmdGisInput.cmdGisInput#36.Signal
w 264 187 100 0 n#67 hwin.hwin#5.in 288 176 288 176 cmdGisInput.cmdGisInput#34.Signal
w 264 2027 100 0 n#66 hwin.hwin#2.in 288 2016 288 2016 cmdGisInput.cmdGisInput#33.Signal
w 2520 1507 100 0 n#25 embbos.embbos#84.OUT 2544 1504 2544 1504 hwout.hwout#24.outp
w 2504 1971 100 0 n#22 embbos.embbos#20.OUT 2528 1968 2528 1968 hwout.hwout#21.outp
s 2144 1104 100 0 Interlock signals are sent vial a differential pair of TTL signals
s 2144 1072 100 0 The state of the lines indicates the following conditions
s 2144 1040 100 0 bit 0, bit 1
s 2160 976 100 0 1     0     : Interlock demand
s 2160 944 100 0 0     1     : Normal 'safe' condition
s 2160 1008 100 0 0     0     : Illegal state
s 2160 912 100 0 1     1     : No signal
s 2096 1632 100 0 Default to clear on start-up
s 2688 -16 100 0 Interlock system/PCS interface
s 2688 48 100 0 File: cmdGisInterface
s 2448 -32 100 0 RGO Cambridge
s 2448 32 100 0 John Maclean
s 2080 2112 100 0 Default to clear on start-up
s 1072 2032 100 0 Acknowledge recipt of service
s 1072 2000 100 0 interlock and that PSS is now off
[cell use]
use hwin 1024 919 100 0 hwin#90
xform 0 1120 960
p 1120 960 100 2048 -1 val(in):$(top)cmd:estop
use hwin 1024 951 100 0 hwin#88
xform 0 1120 992
p 1120 992 100 2048 -1 val(in):$(top)cmd:quake
use hwin 2096 1495 100 0 hwin#85
xform 0 2192 1536
p 2192 1536 100 2048 -1 val(in):0
use hwin 96 1943 100 0 hwin#72
xform 0 192 1984
p 192 1984 100 2048 -1 val(in):$(thermalEvent)
use hwin 120 1608 100 0 hwin#17
xform 0 192 1648
p 99 1640 100 0 -1 val(in):#C0 S16
use hwin 120 504 100 0 hwin#14
xform 0 192 544
p 99 536 100 0 -1 val(in):#C0 S18
use hwin 120 872 100 0 hwin#11
xform 0 192 912
p 99 904 100 0 -1 val(in):#C0 S24
use hwin 120 1240 100 0 hwin#8
xform 0 192 1280
p 99 1272 100 0 -1 val(in):#C0 S26
use hwin 120 136 100 0 hwin#5
xform 0 192 176
p 99 168 100 0 -1 val(in):#C0 S28
use hwin 120 1976 100 0 hwin#2
xform 0 192 2016
p 99 2008 100 0 -1 val(in):#C0 S30
use hwin 96 1575 100 0 hwin#74
xform 0 192 1616
p 192 1616 100 2048 -1 val(in):$(serviceEvent)
use hwin 96 1207 100 0 hwin#76
xform 0 192 1248
p 192 1248 100 2048 -1 val(in):$(surfHeatEvent)
use hwin 96 839 100 0 hwin#78
xform 0 192 880
p 192 880 100 2048 -1 val(in):$(quakeEvent)
use hwin 96 471 100 0 hwin#80
xform 0 192 512
p 192 512 100 2048 -1 val(in):$(estopEvent)
use hwin 96 103 100 0 hwin#82
xform 0 192 144
p 192 144 100 2048 -1 val(in):$(toppleEvent)
use hwin 1344 2087 100 0 hwin#93
xform 0 1440 2128
p 1440 2128 100 2048 -1 val(in):$(top)cmd:service
use hwin 1344 2055 100 0 hwin#95
xform 0 1440 2096
p 1440 2096 100 2048 -1 val(in):$(top)pssOn
use ecalcs 1216 519 100 0 ecalcs#87
xform 0 1360 784
p 1280 512 100 0 1 CALC:A||B
p 1280 480 100 0 1 SCAN:.2 second
p 1328 1040 100 1024 -1 name:$(top)cmd:quakeOrEstop
use ecalcs 1536 1655 100 0 ecalcs#92
xform 0 1680 1920
p 1600 1616 100 0 1 CALC:A && !B
p 1600 1584 100 0 1 SCAN:1 second
p 1648 1648 100 1024 -1 name:$(top)cmd:servIlkAck
use embbos 2288 1415 100 0 embbos#84
xform 0 2416 1504
p 2352 1408 100 0 1 DTYP:XYCOM-240
p 2352 1376 100 0 1 NOBT:2
p 2480 1312 100 0 1 ONST:INTERLOCK
p 2720 1312 100 0 1 ONSV:MAJOR
p 2352 1312 100 0 1 ONVL:2
p 2480 1376 100 0 1 PINI:YES
p 2480 1344 100 0 1 ZRST:CLEAR
p 2720 1344 100 0 1 ZRSV:NO_ALARM
p 2352 1344 100 0 1 ZRVL:1
p 2416 1584 100 1024 -1 name:$(top)cmd:Event2Ilck
use embbos 2272 1879 100 0 embbos#20
xform 0 2400 1968
p 2336 1872 100 0 1 DTYP:XYCOM-240
p 2336 1840 100 0 1 NOBT:2
p 2352 1744 100 0 1 OMSL:closed_loop
p 2464 1776 100 0 1 ONST:INTERLOCK
p 2704 1776 100 0 1 ONSV:MAJOR
p 2336 1776 100 0 1 ONVL:2
p 2464 1840 100 0 1 PINI:YES
p 2464 1808 100 0 1 ZRST:CLEAR
p 2704 1808 100 0 1 ZRSV:NO_ALARM
p 2336 1808 100 0 1 ZRVL:1
p 2400 2048 100 1024 -1 name:$(top)cmd:Event1Ilck
use cmdGisInput 256 1831 100 0 cmdGisInput#33
xform 0 496 2024
p 368 1872 100 0 -1 seta:channel thermal
use cmdGisInput 256 -9 100 0 cmdGisInput#34
xform 0 496 184
p 368 32 100 0 -1 seta:channel topple
use cmdGisInput 256 727 100 0 cmdGisInput#35
xform 0 496 920
p 368 768 100 0 -1 seta:channel quake
use cmdGisInput 256 1095 100 0 cmdGisInput#36
xform 0 496 1288
p 368 1136 100 0 -1 seta:channel surfHeat
use cmdGisInput 256 359 100 0 cmdGisInput#37
xform 0 496 552
p 368 400 100 0 -1 seta:channel estop
use cmdGisInput 256 1463 100 0 cmdGisInput#38
xform 0 496 1656
p 368 1504 100 0 -1 seta:channel service
use hwout 2544 1463 100 0 hwout#24
xform 0 2640 1504
p 2640 1504 100 1536 -1 val(outp):#C0 S26
use hwout 2528 1927 100 0 hwout#21
xform 0 2624 1968
p 2624 1968 100 1536 -1 val(outp):#C0 S24
use bc200tr -176 -232 -100 0 frame
xform 0 1504 1072
[comments]
