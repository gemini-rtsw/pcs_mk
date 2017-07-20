[schematic2]
uniq 27
[tools]
[detail]
w 728 3330 100 0 n#26 hwin.hwin#22.in 704 3328 800 3328 ecalcs.ecalcs#5.INPJ
w 728 3362 100 0 n#25 hwin.hwin#21.in 704 3360 800 3360 ecalcs.ecalcs#5.INPI
w 728 4002 100 0 n#24 hwin.hwin#20.in 704 4000 800 4000 ecalcs.ecalcs#0.INPJ
w 728 4034 100 0 n#23 hwin.hwin#19.in 704 4032 800 4032 ecalcs.ecalcs#0.INPI
w 1336 3906 100 0 n#18 ecalcs.ecalcs#0.FLNK 1088 4128 1216 4128 1216 3904 1504 3904 ecalcs.ecalcs#15.SLNK
w 1176 4098 100 0 n#17 ecalcs.ecalcs#0.VAL 1088 4096 1312 4096 1312 4288 1504 4288 ecalcs.ecalcs#15.INPA
w 1378 3864 100 0 n#16 ecalcs.ecalcs#5.VAL 1088 3424 1376 3424 1376 4256 1504 4256 ecalcs.ecalcs#15.INPB
w 920 3746 100 0 n#14 ecalcs.ecalcs#5.FLNK 1088 3456 1248 3456 1248 3744 640 3744 640 3904 800 3904 ecalcs.ecalcs#0.SLNK
w 728 3522 100 0 n#13 hwin.hwin#11.in 704 3520 800 3520 ecalcs.ecalcs#5.INPD
w 728 3554 100 0 n#12 hwin.hwin#10.in 704 3552 800 3552 ecalcs.ecalcs#5.INPC
w 734 3618 100 0 n#9 hwin.hwin#6.in 704 3616 800 3616 ecalcs.ecalcs#5.INPA
w 734 3586 100 0 n#8 hwin.hwin#7.in 704 3584 800 3584 ecalcs.ecalcs#5.INPB
w 734 4290 100 0 n#4 hwin.hwin#1.in 704 4288 800 4288 ecalcs.ecalcs#0.INPA
w 734 4258 100 0 n#3 hwin.hwin#2.in 704 4256 800 4256 ecalcs.ecalcs#0.INPB
s 2864 2464 100 0 File: cssApatureTemp
s 2864 2400 100 0 Temperature sensor processing
s 2624 2464 100 0 John Maclean
s 2624 2400 100 0 RGO Cambridge
n 1440 3264 1952 3584 100
If in simulation mode the records take
their value from the top level
temperature record which can be set from
the enf\ngineeing display 
_
[cell use]
use hwin 536 3288 100 0 hwin#22
xform 0 608 3328
p 288 3310 100 0 -1 val(in):$(top)simFull
use hwin 536 3320 100 0 hwin#21
xform 0 608 3360
p 288 3358 100 0 -1 val(in):$(top)temperature
use hwin 536 3960 100 0 hwin#20
xform 0 608 4000
p 288 3982 100 0 -1 val(in):$(top)simFull
use hwin 536 3992 100 0 hwin#19
xform 0 608 4032
p 288 4030 100 0 -1 val(in):$(top)temperature
use ecalcs 824 3816 100 0 ecalcs#0
xform 0 944 4080
p 512 3966 100 0 0 EGU:C
p 848 3806 100 0 1 SCAN:Passive
p 988 4336 100 1024 1 name:$(top)css:innerApertureTemp
p 848 3774 100 0 1 CALC:J=0?(A+B)/2:I
p 1056 3806 100 0 1 PREC:2
use ecalcs 824 3144 100 0 ecalcs#5
xform 0 944 3408
p 512 3294 100 0 0 EGU:C
p 848 3134 100 0 1 SCAN:5 second
p 988 3664 100 1024 1 name:$(top)css:outerApertureTemp
p 848 3102 100 0 1 CALC:J=0?(A+B+C+D)/4:I
p 848 3070 100 0 1 PREC:2
use ecalcs 1528 3816 100 0 ecalcs#15
xform 0 1648 4080
p 1216 3966 100 0 0 EGU:C
p 1552 3806 100 0 1 SCAN:Passive
p 1692 4336 100 1024 1 name:$(top)css:meanApertureTemp
p 1552 3774 100 0 1 CALC:(A+B)/2
p 1552 3742 100 0 1 PREC:2
use hwin 536 4248 100 0 hwin#1
xform 0 608 4288
p 240 4270 100 0 -1 val(in):$(top)ANB001:ExtTemp1
use hwin 536 4216 100 0 hwin#2
xform 0 608 4256
p 240 4238 100 0 -1 val(in):$(top)ANB007:ExtTemp1
use hwin 536 3576 100 0 hwin#6
xform 0 608 3616
p 240 3598 100 0 -1 val(in):$(top)ANB089:ExtTemp1
use hwin 536 3544 100 0 hwin#7
xform 0 608 3584
p 240 3566 100 0 -1 val(in):$(top)ANB097:ExtTemp1
use hwin 536 3512 100 0 hwin#10
xform 0 608 3552
p 240 3534 100 0 -1 val(in):$(top)ANB107:ExtTemp1
use hwin 536 3480 100 0 hwin#11
xform 0 608 3520
p 240 3502 100 0 -1 val(in):$(top)ANB115:ExtTemp1
use bc200tr 32 2184 -100 0 frame
xform 0 1712 3488
[comments]
