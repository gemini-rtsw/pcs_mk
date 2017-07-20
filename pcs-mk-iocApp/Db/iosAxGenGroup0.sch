[schematic2]
uniq 33
[tools]
[detail]
w 1412 795 100 2 n#32 hwin.hwin#31.in 1408 800 1408 800 ecalcs.ANB00mode.INPJ
w 1412 827 100 2 n#30 hwin.hwin#29.in 1408 832 1408 832 ecalcs.ANB00mode.INPI
w 1412 859 100 2 n#28 hwin.hwin#27.in 1408 864 1408 864 ecalcs.ANB00mode.INPH
w 1412 891 100 2 n#26 hwin.hwin#25.in 1408 896 1408 896 ecalcs.ANB00mode.INPG
w 1412 923 100 2 n#24 hwin.hwin#23.in 1408 928 1408 928 ecalcs.ANB00mode.INPF
w 1412 955 100 2 n#22 hwin.hwin#21.in 1408 960 1408 960 ecalcs.ANB00mode.INPE
w 1412 987 100 2 n#20 hwin.hwin#19.in 1408 992 1408 992 ecalcs.ANB00mode.INPD
w 1412 1019 100 2 n#18 hwin.hwin#17.in 1408 1024 1408 1024 ecalcs.ANB00mode.INPC
w 1412 1051 100 2 n#16 hwin.hwin#15.in 1408 1056 1408 1056 ecalcs.ANB00mode.INPB
w 1412 1083 100 2 n#14 hwin.hwin#13.in 1408 1088 1408 1088 ecalcs.ANB00mode.INPA
s 2880 64 100 0 File: iosAxGenGroup0
s 2880 0 100 0 Axial Node general I/O
s 2640 0 100 0 RGO Cambridge
s 2640 64 100 0 John Maclean
s 576 2016 300 0 This diagram is for boxes 1-9 and 120 only
[cell use]
use hwin 1216 759 100 0 hwin#31
xform 0 1312 800
p 1312 800 100 2048 -1 val(in):$(top)ANB120:mode
use hwin 1216 791 100 0 hwin#29
xform 0 1312 832
p 1312 832 100 2048 -1 val(in):$(top)ANB009:mode
use hwin 1216 823 100 0 hwin#27
xform 0 1312 864
p 1312 864 100 2048 -1 val(in):$(top)ANB008:mode
use hwin 1216 855 100 0 hwin#25
xform 0 1312 896
p 1312 896 100 2048 -1 val(in):$(top)ANB007:mode
use hwin 1216 887 100 0 hwin#23
xform 0 1312 928
p 1312 928 100 2048 -1 val(in):$(top)ANB006:mode
use hwin 1216 919 100 0 hwin#21
xform 0 1312 960
p 1312 960 100 2048 -1 val(in):$(top)ANB005:mode
use hwin 1216 951 100 0 hwin#19
xform 0 1312 992
p 1312 992 100 2048 -1 val(in):$(top)ANB004:mode
use hwin 1216 983 100 0 hwin#17
xform 0 1312 1024
p 1312 1024 100 2048 -1 val(in):$(top)ANB003:mode
use hwin 1216 1015 100 0 hwin#15
xform 0 1312 1056
p 1312 1056 100 2048 -1 val(in):$(top)ANB002:mode
use hwin 1216 1047 100 0 hwin#13
xform 0 1312 1088
p 1312 1088 100 2048 -1 val(in):$(top)ANB001:mode
use ecalcs 1616 1088 100 0 ANB00mode
xform 0 1552 880
p 1536 672 100 0 1 CALC:A+B+C+D+E+F+G+H+I+J
p 1536 1088 100 0 -1 PV:$(top)
p 1536 640 100 0 1 SCAN:1 second
use iosAxGenIo 2136 1320 100 0 iosAxGenIo#10
xform 0 2240 1456
p 2192 1360 100 0 -1 seta:box 120
use iosAxGenIo 1752 1320 100 0 iosAxGenIo#9
xform 0 1856 1456
p 1808 1360 100 0 -1 seta:box 009
use iosAxGenIo 1368 1320 100 0 iosAxGenIo#8
xform 0 1472 1456
p 1424 1360 100 0 -1 seta:box 008
use iosAxGenIo 984 1320 100 0 iosAxGenIo#7
xform 0 1088 1456
p 1040 1360 100 0 -1 seta:box 007
use iosAxGenIo 600 1320 100 0 iosAxGenIo#6
xform 0 704 1456
p 656 1360 100 0 -1 seta:box 006
use iosAxGenIo 2136 1672 100 0 iosAxGenIo#4
xform 0 2240 1808
p 2192 1712 100 0 -1 seta:box 005
use iosAxGenIo 1752 1672 100 0 iosAxGenIo#3
xform 0 1856 1808
p 1808 1712 100 0 -1 seta:box 004
use iosAxGenIo 1368 1672 100 0 iosAxGenIo#2
xform 0 1472 1808
p 1424 1712 100 0 -1 seta:box 003
use iosAxGenIo 984 1672 100 0 iosAxGenIo#1
xform 0 1088 1808
p 1040 1712 100 0 -1 seta:box 002
use iosAxGenIo 600 1672 100 0 iosAxGenIo#0
xform 0 704 1808
p 656 1712 100 0 -1 seta:box 001
use bc200tr 48 -216 -100 0 frame
xform 0 1728 1088
[comments]
