[schematic2]
uniq 35
[tools]
[detail]
w 1572 1051 100 2 n#34 hwin.hwin#15.in 1568 1056 1568 1056 ecalcs.mode.INPB
w 1572 795 100 2 n#31 hwin.hwin#30.in 1568 800 1568 800 ecalcs.mode.INPJ
w 1572 827 100 2 n#29 hwin.hwin#28.in 1568 832 1568 832 ecalcs.mode.INPI
w 1572 859 100 2 n#27 hwin.hwin#26.in 1568 864 1568 864 ecalcs.mode.INPH
w 1572 891 100 2 n#25 hwin.hwin#24.in 1568 896 1568 896 ecalcs.mode.INPG
w 1572 923 100 2 n#23 hwin.hwin#22.in 1568 928 1568 928 ecalcs.mode.INPF
w 1572 955 100 2 n#21 hwin.hwin#20.in 1568 960 1568 960 ecalcs.mode.INPE
w 1572 987 100 2 n#19 hwin.hwin#18.in 1568 992 1568 992 ecalcs.mode.INPD
w 1572 1019 100 2 n#17 hwin.hwin#16.in 1568 1024 1568 1024 ecalcs.mode.INPC
w 1572 1083 100 2 n#14 hwin.hwin#13.in 1568 1088 1568 1088 ecalcs.mode.INPA
s 2640 64 100 0 John Maclean
s 2640 0 100 0 RGO Cambridge
s 2880 64 100 0 File: iosAxGenGroup1.sch
s 2880 0 100 0 Axial Node general I/O
[cell use]
use hwin 1376 759 100 0 hwin#30
xform 0 1472 800
p 1472 800 100 2048 -1 val(in):$(top)ANB$(group)9:mode
use hwin 1376 791 100 0 hwin#28
xform 0 1472 832
p 1472 832 100 2048 -1 val(in):$(top)ANB$(group)8:mode
use hwin 1376 823 100 0 hwin#26
xform 0 1472 864
p 1472 864 100 2048 -1 val(in):$(top)ANB$(group)7:mode
use hwin 1376 855 100 0 hwin#24
xform 0 1472 896
p 1472 896 100 2048 -1 val(in):$(top)ANB$(group)6:mode
use hwin 1376 887 100 0 hwin#22
xform 0 1472 928
p 1472 928 100 2048 -1 val(in):$(top)ANB$(group)5:mode
use hwin 1376 919 100 0 hwin#20
xform 0 1472 960
p 1472 960 100 2048 -1 val(in):$(top)ANB$(group)4:mode
use hwin 1376 951 100 0 hwin#18
xform 0 1472 992
p 1472 992 100 2048 -1 val(in):$(top)ANB$(group)3:mode
use hwin 1376 983 100 0 hwin#16
xform 0 1472 1024
p 1472 1024 100 2048 -1 val(in):$(top)ANB$(group)2:mode
use hwin 1376 1015 100 0 hwin#15
xform 0 1472 1056
p 1472 1056 100 2048 -1 val(in):$(top)ANB$(group)1:mode
use hwin 1376 1047 100 0 hwin#13
xform 0 1472 1088
p 1472 1088 100 2048 -1 val(in):$(top)ANB$(group)0:mode
use ecalcs 1888 1072 100 0 mode
xform 0 1712 880
p 1616 624 100 0 1 CALC:A+B+C+C+D+E+F+G+H+I+J
p 1280 734 100 0 0 PREC:1
p 1680 1072 100 0 -1 PV:$(top)ANB$(group)
p 1616 592 100 0 1 SCAN:1 second
use iosAxGenIo 600 1672 100 0 iosAxGenIo#0
xform 0 704 1808
p 656 1712 100 0 -1 seta:box $(group)0
use iosAxGenIo 984 1672 100 0 iosAxGenIo#1
xform 0 1088 1808
p 1040 1712 100 0 -1 seta:box $(group)1
use iosAxGenIo 1368 1672 100 0 iosAxGenIo#2
xform 0 1472 1808
p 1424 1712 100 0 -1 seta:box $(group)2
use iosAxGenIo 1752 1672 100 0 iosAxGenIo#3
xform 0 1856 1808
p 1808 1712 100 0 -1 seta:box $(group)3
use iosAxGenIo 2136 1672 100 0 iosAxGenIo#4
xform 0 2240 1808
p 2192 1712 100 0 -1 seta:box $(group)4
use iosAxGenIo 600 1320 100 0 iosAxGenIo#6
xform 0 704 1456
p 656 1360 100 0 -1 seta:box $(group)5
use iosAxGenIo 984 1320 100 0 iosAxGenIo#7
xform 0 1088 1456
p 1040 1360 100 0 -1 seta:box $(group)6
use iosAxGenIo 1368 1320 100 0 iosAxGenIo#8
xform 0 1472 1456
p 1424 1360 100 0 -1 seta:box $(group)7
use iosAxGenIo 1752 1320 100 0 iosAxGenIo#9
xform 0 1856 1456
p 1808 1360 100 0 -1 seta:box $(group)8
use iosAxGenIo 2136 1320 100 0 iosAxGenIo#10
xform 0 2240 1456
p 2192 1360 100 0 -1 seta:box $(group)9
use bc200tr 48 -216 -100 0 frame
xform 0 1728 1088
[comments]
