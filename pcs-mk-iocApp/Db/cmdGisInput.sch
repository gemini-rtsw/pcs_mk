[schematic2]
uniq 64
[tools]
[detail]
w 584 1931 100 0 n#63 hwout.hwout#62.outp 608 1920 608 1920 ebos.ebos#59.OUT
w 328 1923 100 0 n#61 hwin.hwin#60.in 352 1920 352 1920 ebos.ebos#59.SDIS
w 2088 1219 100 0 n#58 eevents.eevents#48.SDIS 2272 1216 1952 1216 elongouts.elongouts#52.VAL
w 1928 1195 100 0 n#57 hwout.hwout#56.outp 1952 1184 1952 1184 elongouts.elongouts#52.OUT
w 2088 1251 100 0 n#55 elongouts.elongouts#52.FLNK 1952 1248 2272 1248 eevents.eevents#48.SLNK
w 1608 1259 100 0 n#54 elongouts.elongouts#52.DOL 1696 1248 1568 1248 1568 1184 1504 1184 ecalcs.ecalcs#31.VAL
w 1576 1227 100 0 n#53 ecalcs.ecalcs#31.FLNK 1504 1216 1696 1216 elongouts.elongouts#52.SLNK
w 2168 1291 100 0 eventNum inhier.eventNum.P 2112 1280 2272 1280 eevents.eevents#48.INP
w 816 1299 100 0 n#33 embbis.embbis#1.VAL 624 1296 1056 1296 1056 1376 1216 1376 ecalcs.ecalcs#31.INPA
w 848 1331 100 0 n#32 embbis.embbis#1.FLNK 624 1328 1120 1328 1120 992 1216 992 ecalcs.ecalcs#31.SLNK
w 276 1347 100 0 Demand inhier.Signal.P 256 1344 368 1344 embbis.embbis#1.INP
s 208 704 100 0 1     0     : Interlock demand
s 208 736 100 0 0     1     : Normal 'safe' condition
s 288 1696 100 0 to ensure simulate value is processed
s 288 1728 100 0 Make input record process in simulate mode
s 208 672 100 0 1     1     : No signal
s 208 768 100 0 0     0     : Illegal state
s 192 800 100 0 bit 0, bit 1
s 192 832 100 0 The state of the lines indicates the following conditions
s 192 864 100 0 Interlock signals are sent vial a differential pair of TTL signals
s 2688 -16 100 0 Interlock system/PCS interface
s 2448 -32 100 0 RGO Cambridge
s 2448 32 100 0 John Maclean
s 2688 48 100 0 File: cmdGisInput
s 1152 832 100 0 Output = 0 for no interlock
s 1152 800 100 0 otherwise output = 1
s 2272 1088 100 0 An EPICS soft event is only generated
s 2272 1056 100 0 when the interlock inputs enters an
s 2272 1024 100 0 INTERLOCKED state, not when the input
s 2272 992 100 0 chenges to CLEAR.  The event can thus
s 2272 960 100 0 be used to cause interlock actions to
s 2272 928 100 0 occur without testing the input value.
[cell use]
use hwout 608 1879 100 0 hwout#62
xform 0 704 1920
p 704 1920 100 1536 -1 val(outp):$(top)cmd:$(channel)Ilck.PROC
use hwout 1952 1143 100 0 hwout#56
xform 0 2048 1184
p 2048 1184 100 1536 -1 val(outp):@GIS$(channel)
use hwin 160 1879 100 0 hwin#60
xform 0 256 1920
p 256 1920 100 2048 -1 val(in):$(top)simFull .NPP .NMS
use ebos 352 1863 100 0 ebos#59
xform 0 480 1952
p 416 1824 100 0 1 DISV:0
p 416 1792 100 0 1 SCAN:10 second
p 464 1856 100 1024 1 name:$(top)cmd:$(channel)simProc
use elongouts 1696 1127 100 0 elongouts#52
xform 0 1824 1216
p 1632 1120 100 0 1 DTYP:Global Variable
p 1632 1088 100 0 1 OMSL:closed_loop
p 1824 1296 100 1024 -1 name:$(top)cmd:$(channel)Var
use inhier 144 1328 100 0 Signal
xform 0 256 1344
use inhier 2096 1312 100 0 eventNum
xform 0 2112 1280
use eevents 2272 1159 100 0 eevents#48
xform 0 2416 1248
p 2336 1152 100 0 1 DISV:0
p 2416 1328 100 1024 -1 name:$(top)cmd:$(channel)Event
use ecalcs 1216 903 100 0 ecalcs#31
xform 0 1360 1168
p 1232 864 100 0 1 CALC:A#0
p 1009 1334 100 0 0 DESC:convert ilk sig to 0/1
p 1360 1408 100 1024 -1 name:$(top)cmd:$(channel)
use embbis 392 1240 100 0 embbis#1
xform 0 496 1312
p 432 1070 100 0 1 DTYP:XYCOM-240
p 688 1102 100 0 0 EISV:NO_ALARM
p 432 1230 100 0 1 NOBT:2
p 560 1166 100 0 1 ONST:INTERLOCKED
p 864 1166 100 0 1 ONSV:MAJOR
p 432 1166 100 0 1 ONVL:2
p 80 1230 100 0 0 PINI:NO
p 432 1038 100 0 1 SCAN:I/O Intr
p 432 1008 100 0 1 SIML:$(top)simFull .NPP .NMS
p 80 1102 100 0 0 SIMS:NO_ALARM
p 432 976 100 0 1 SIOL:0
p 560 1102 100 0 1 THST:NO SIGNAL
p 864 1102 100 0 1 THSV:MAJOR
p 432 1102 100 0 1 THVL:3
p 304 974 100 0 0 TVVL:0
p 560 1134 100 0 1 TWST:ILLEGAL INPUT
p 864 1134 100 0 1 TWSV:MAJOR
p 432 1134 100 0 1 TWVL:0
p 560 1198 100 0 1 ZRST:CLEAR
p 864 1198 100 0 1 ZRSV:NO_ALARM
p 432 1198 100 0 1 ZRVL:1
p 368 1390 100 0 -1 name:$(top)cmd:$(channel)Ilck
use bc200tr -176 -232 -100 0 frame
xform 0 1504 1072
[comments]
