[schematic2]
uniq 30
[tools]
[detail]
s 2416 240 100 0 Andy Foster
s 2400 192 100 0 RGO, Cambridge
s 2736 240 150 0 Gemini PCS
s 2608 112 100 0 15 OCT 1996
[cell use]
use esirs 2120 2056 100 0 esirs#29
xform 0 2304 2208
p 2304 2270 100 0 1 FTVL:LONG
p 2047 1696 100 0 0 PREC:8
p 2224 2174 100 0 1 SNAM:inPositionSUB
p 2176 2366 100 0 -1 name:$(top)modeS
use esirs 2136 440 100 0 esirs#28
xform 0 2320 592
p 2320 654 100 0 1 FTVL:DOUBLE
p 2063 80 100 0 0 PREC:8
p 2192 734 100 0 -1 name:$(top)ChillerSetPoint
use esirs 1608 88 100 0 esirs#27
xform 0 1792 240
p 1792 302 100 0 1 FTVL:DOUBLE
p 1535 -272 100 0 0 PREC:8
p 1712 382 100 0 -1 name:$(top)errorZ
use esirs 1096 88 100 0 esirs#26
xform 0 1280 240
p 1280 302 100 0 1 FTVL:DOUBLE
p 1023 -272 100 0 0 PREC:8
p 1200 382 100 0 -1 name:$(top)errorY
use esirs 600 88 100 0 esirs#25
xform 0 784 240
p 784 302 100 0 1 FTVL:DOUBLE
p 527 -272 100 0 0 PREC:8
p 704 382 100 0 -1 name:$(top)errorX
use esirs 1592 424 100 0 esirs#24
xform 0 1776 576
p 1776 638 100 0 1 FTVL:DOUBLE
p 1519 64 100 0 0 PREC:8
p 1680 718 100 0 -1 name:$(top)errorRotZ
use esirs 1096 424 100 0 esirs#23
xform 0 1280 576
p 1280 654 100 0 1 FTVL:DOUBLE
p 1023 64 100 0 0 PREC:8
p 1200 718 100 0 -1 name:$(top)errorRotY
use esirs 2120 952 100 0 esirs#22
xform 0 2304 1104
p 2304 1166 100 0 1 FTVL:DOUBLE
p 2047 592 100 0 0 PREC:8
p 2224 1262 100 0 -1 name:$(top)positionZ
use esirs 2120 1336 100 0 esirs#21
xform 0 2304 1488
p 2304 1550 100 0 1 FTVL:DOUBLE
p 2047 976 100 0 0 PREC:8
p 2208 1646 100 0 -1 name:$(top)positionY
use esirs 2120 1704 100 0 esirs#20
xform 0 2304 1856
p 2304 1918 100 0 1 FTVL:DOUBLE
p 2047 1344 100 0 0 PREC:8
p 2208 1998 100 0 -1 name:$(top)positionX
use esirs 1608 952 100 0 esirs#19
xform 0 1792 1104
p 1792 1166 100 0 1 FTVL:DOUBLE
p 1535 592 100 0 0 PREC:8
p 1680 1262 100 0 -1 name:$(top)positionRotZ
use esirs 1608 1336 100 0 esirs#18
xform 0 1792 1488
p 1792 1550 100 0 1 FTVL:DOUBLE
p 1535 976 100 0 0 PREC:8
p 1680 1646 100 0 -1 name:$(top)positionRotY
use esirs 1048 952 100 0 esirs#15
xform 0 1232 1104
p 1248 1166 100 0 1 FTVL:LONG
p 1136 1038 100 0 1 SNAM:stateSUB
p 1120 1262 100 0 -1 name:$(top)statePassive
use esirs 1608 1704 100 0 esirs#8
xform 0 1792 1856
p 1792 1918 100 0 1 FTVL:DOUBLE
p 1535 1344 100 0 0 PREC:8
p 1648 2014 100 0 -1 name:$(top)positionRotX
use esirs 1608 2056 100 0 esirs#6
xform 0 1792 2208
p 1792 2270 100 0 1 FTVL:DOUBLE
p 1535 1696 100 0 0 PREC:8
p 1664 2366 100 0 -1 name:$(top)positionThermal
use esirs 1048 1336 100 0 esirs#5
xform 0 1232 1488
p 1248 1550 100 0 1 FTVL:LONG
p 1136 1422 100 0 1 SNAM:stateSUB
p 1120 1646 100 0 -1 name:$(top)stateActive
use esirs 1064 1704 100 0 esirs#4
xform 0 1248 1856
p 1280 1918 100 0 1 FTVL:LONG
p 1152 1774 100 0 1 SNAM:stateSUB
p 1152 2014 100 0 -1 name:$(top)stateApss
use esirs 1064 2056 100 0 esirs#3
xform 0 1248 2208
p 1280 2270 100 0 1 FTVL:LONG
p 1152 2126 100 0 1 SNAM:stateSUB
p 1136 2366 100 0 -1 name:$(top)stateThermal
use esirs 24 2056 100 0 esirs#2
xform 0 208 2208
p 240 2270 100 0 1 FTVL:LONG
p 128 2126 100 0 1 SNAM:rawstateSUB
p 128 2366 100 0 -1 name:$(top)state
use esirs 552 2056 100 0 esirs#1
xform 0 736 2208
p 768 2270 100 0 1 FTVL:LONG
p 640 2142 100 0 1 SNAM:inPositionSUB
p 608 2366 100 0 -1 name:$(top)inPositionThermal
use esirs 40 1688 100 0 esirs#0
xform 0 224 1840
p 144 1856 100 0 1 FTVL:STRING
p -33 1104 100 0 0 HHSV:MAJOR
p -33 1072 100 0 0 HSV:MINOR
p -33 1200 100 0 0 LOLO:0
p -33 1136 100 0 0 LOW:0
p 144 1758 100 0 1 SNAM:healthSUB
p 144 1998 100 0 -1 name:$(top)health
use esirs 56 424 100 0 esirs#10
xform 0 240 576
p 240 638 100 0 1 FTVL:DOUBLE
p -17 64 100 0 0 PREC:8
p 128 718 100 0 -1 name:$(top)errorThermal
use esirs 600 424 100 0 esirs#12
xform 0 784 576
p 784 638 100 0 1 FTVL:DOUBLE
p 527 64 100 0 0 PREC:8
p 672 718 100 0 -1 name:$(top)errorRotX
use esirs 552 1688 100 0 esirs#13
xform 0 736 1840
p 768 1902 100 0 1 FTVL:LONG
p 640 1774 100 0 1 SNAM:inPositionSUB
p 608 1982 100 0 -1 name:$(top)inPositionFigure
use esirs 552 1336 100 0 esirs#14
xform 0 736 1488
p 752 1550 100 0 1 FTVL:LONG
p 608 1406 100 0 1 SNAM:inPositionSUB
p 576 1630 100 0 -1 name:$(top)inPositionDefinition
use esirs 40 1336 100 0 esirs#16
xform 0 224 1488
p 240 1550 100 0 1 FTVL:LONG
p 144 1406 100 0 1 SNAM:debugSUB
p 144 1646 100 0 -1 name:$(top)debugS
use esirs 40 984 100 0 esirs#17
xform 0 224 1136
p 240 1198 100 0 1 FTVL:LONG
p 112 1054 100 0 1 SNAM:simulateSUB
p 144 1278 100 0 -1 name:$(top)simulateS
use bc200tr -192 -40 -100 0 frame
xform 0 1488 1264
[comments]
