[schematic2]
uniq 13
[tools]
[detail]
w 1956 1499 100 2 n#12 hwin.hwin#9.in 1952 1504 1952 1504 ecalcs.SGBmodes.INPC
w 1956 1467 100 2 n#11 hwin.hwin#10.in 1952 1472 1952 1472 ecalcs.SGBmodes.INPD
w 1956 1531 100 2 n#8 hwin.hwin#7.in 1952 1536 1952 1536 ecalcs.SGBmodes.INPB
w 1956 1563 100 2 n#6 hwin.hwin#5.in 1952 1568 1952 1568 ecalcs.SGBmodes.INPA
s 3168 304 100 0 Strain Gauge I/O
s 3168 368 100 0 File: iosStrainGauges
s 2944 304 100 0 RGO Cambridge
s 2944 368 100 0 John Maclean
[cell use]
use hwin 1760 1431 100 0 hwin#10
xform 0 1856 1472
p 1856 1472 100 2048 -1 val(in):$(top)SGB040:mode
use hwin 1760 1463 100 0 hwin#9
xform 0 1856 1504
p 1856 1504 100 2048 -1 val(in):$(top)SGB039:mode
use hwin 1760 1495 100 0 hwin#7
xform 0 1856 1536
p 1856 1536 100 2048 -1 val(in):$(top)SGB038:mode
use hwin 1760 1527 100 0 hwin#5
xform 0 1856 1568
p 1856 1568 100 2048 -1 val(in):$(top)SGB037:mode
use ecalcs 2144 1568 100 0 SGBmodes
xform 0 2096 1360
p 2112 1184 100 0 1 CALC:A+B+C+D
p 2064 1568 100 0 -1 PV:$(top)
p 2112 1152 100 0 1 SCAN:1 second
use iosSgb 952 1832 100 0 iosSgb#0
xform 0 1080 1984
p 944 1870 100 0 1 seta:box 037
use iosSgb 1400 1832 100 0 iosSgb#1
xform 0 1528 1984
p 1392 1870 100 0 1 seta:box 038
use iosSgb 1784 1832 100 0 iosSgb#2
xform 0 1912 1984
p 1776 1870 100 0 1 seta:box 039
use iosSgb 2168 1832 100 0 iosSgb#3
xform 0 2296 1984
p 2160 1870 100 0 1 seta:box 040
use bc200tr 352 88 -100 0 frame
xform 0 2032 1392
[comments]
