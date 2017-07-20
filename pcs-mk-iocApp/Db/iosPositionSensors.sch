[schematic2]
uniq 13
[tools]
[detail]
s 1136 1872 300 0 Other position sensors are brought in on the pneumatic preload boxes
s 1136 1984 300 0 There is only one PNB dedicated to position sensor input
s 3456 400 100 0 pss Position sensor inputs
s 3488 464 100 0 File: iosPositionSensors.sch
s 3216 464 100 0 John Maclean
s 3216 400 100 0 RGO Cambridge
[cell use]
use iosAxGenIo 2248 1480 100 0 iosAxGenIo#2
xform 0 2352 1632
p 2304 1552 100 0 -1 seta:box 002
p 2304 1518 100 0 -1 setb:type PNB
use iosPreloadPnuIo 1800 1352 100 0 iosPreloadPnuIo#1
xform 0 1936 1568
p 1904 1406 100 0 -1 seta:box 002
use bc200tr 624 184 -100 0 frame
xform 0 2304 1488
[comments]
