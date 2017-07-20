[schematic2]
uniq 91
[tools]
[detail]
w 1848 3586 100 0 n#90 hwin.hwin#87.in 1824 3584 1920 3584 ecalcs.ecalcs#72.INPB
w 1848 3554 100 0 n#89 hwin.hwin#88.in 1824 3552 1920 3552 ecalcs.ecalcs#72.INPC
w 1560 3234 100 0 n#86 ecalcs.ecalcs#5.FLNK 1088 3456 1248 3456 1248 3232 1920 3232 ecalcs.ecalcs#72.SLNK
w 1592 3618 100 0 n#85 ecalcs.ecalcs#5.VAL 1088 3424 1312 3424 1312 3616 1920 3616 ecalcs.ecalcs#72.INPA
w 734 3330 100 0 n#34 hwin.hwin#29.in 704 3328 800 3328 ecalcs.ecalcs#5.INPJ
w 734 3362 100 0 n#33 hwin.hwin#30.in 704 3360 800 3360 ecalcs.ecalcs#5.INPI
w 728 3298 100 0 n#32 hwin.hwin#28.in 704 3296 800 3296 ecalcs.ecalcs#5.INPK
w 728 3266 100 0 n#31 hwin.hwin#27.in 704 3264 800 3264 ecalcs.ecalcs#5.INPL
w 728 3394 100 0 n#22 hwin.hwin#26.in 704 3392 800 3392 ecalcs.ecalcs#5.INPH
w 728 3426 100 0 n#21 hwin.hwin#25.in 704 3424 800 3424 ecalcs.ecalcs#5.INPG
w 734 3490 100 0 n#20 hwin.hwin#23.in 704 3488 800 3488 ecalcs.ecalcs#5.INPE
w 734 3458 100 0 n#19 hwin.hwin#24.in 704 3456 800 3456 ecalcs.ecalcs#5.INPF
w 728 3522 100 0 n#13 hwin.hwin#11.in 704 3520 800 3520 ecalcs.ecalcs#5.INPD
w 728 3554 100 0 n#12 hwin.hwin#10.in 704 3552 800 3552 ecalcs.ecalcs#5.INPC
w 734 3618 100 0 n#9 hwin.hwin#6.in 704 3616 800 3616 ecalcs.ecalcs#5.INPA
w 734 3586 100 0 n#8 hwin.hwin#7.in 704 3584 800 3584 ecalcs.ecalcs#5.INPB
s 2864 2464 100 0 File: cssMirrorTemp.sch
s 2864 2400 100 0 Temperature sensor processing
s 2624 2464 100 0 John Maclean
s 2624 2400 100 0 RGO Cambridge
[cell use]
use hwin 536 3576 100 0 hwin#6
xform 0 608 3616
p 240 3598 100 0 -1 val(in):$(top)ANB003:ExtTemp1
use hwin 536 3544 100 0 hwin#7
xform 0 608 3584
p 240 3566 100 0 -1 val(in):$(top)ANB005:ExtTemp1
use hwin 536 3512 100 0 hwin#10
xform 0 608 3552
p 240 3534 100 0 -1 val(in):$(top)ANB009:ExtTemp1
use hwin 536 3480 100 0 hwin#11
xform 0 608 3520
p 240 3502 100 0 -1 val(in):$(top)ANB011:ExtTemp1
use hwin 536 3448 100 0 hwin#23
xform 0 608 3488
p 240 3470 100 0 -1 val(in):$(top)ANB090:ExtTemp1
use hwin 536 3416 100 0 hwin#24
xform 0 608 3456
p 240 3438 100 0 -1 val(in):$(top)ANB091:ExtTemp1
use hwin 536 3384 100 0 hwin#25
xform 0 608 3424
p 240 3406 100 0 -1 val(in):$(top)ANB098:ExtTemp1
use hwin 536 3352 100 0 hwin#26
xform 0 608 3392
p 240 3374 100 0 -1 val(in):$(top)ANB100:ExtTemp1
use hwin 536 3224 100 0 hwin#27
xform 0 608 3264
p 240 3246 100 0 -1 val(in):$(top)ANB117:ExtTemp1
use hwin 536 3256 100 0 hwin#28
xform 0 608 3296
p 240 3278 100 0 -1 val(in):$(top)ANB116:ExtTemp1
use hwin 536 3288 100 0 hwin#29
xform 0 608 3328
p 240 3310 100 0 -1 val(in):$(top)ANB109:ExtTemp1
use hwin 536 3320 100 0 hwin#30
xform 0 608 3360
p 240 3342 100 0 -1 val(in):$(top)ANB108:ExtTemp1
use hwin 1656 3544 100 0 hwin#87
xform 0 1728 3584
p 1424 3582 100 0 -1 val(in):$(top)tms:bulkSim
use hwin 1656 3512 100 0 hwin#88
xform 0 1728 3552
p 1440 3534 100 0 -1 val(in):$(top)simFull
use ecalcs 824 3144 100 0 ecalcs#5
xform 0 944 3408
p 848 3102 100 0 1 CALC:(A+B+C+D+E+F+G+H+I+J+K+L)/12
p 848 3040 100 0 1 EGU:C
p 848 3070 100 0 1 PREC:2
p 848 3134 100 0 1 SCAN:5 second
p 988 3664 100 1024 1 name:$(top)css:calcBulkTemp
use ecalcs 1944 3144 100 0 ecalcs#72
xform 0 2064 3408
p 1968 3102 100 0 1 CALC:C=0?A:B
p 1968 3040 100 0 1 EGU:C
p 1968 3070 100 0 1 PREC:2
p 1968 3134 100 0 1 SCAN:Passive
p 2108 3664 100 1024 1 name:$(top)css:meanBulkTemp
use bc200tr 32 2184 -100 0 frame
xform 0 1712 3488
[comments]
