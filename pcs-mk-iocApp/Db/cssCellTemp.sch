[schematic2]
uniq 70
[tools]
[detail]
w 728 4139 100 0 n#69 hwin.hwin#45.in 704 4128 800 4128 ecalcs.ecalcs#0.INPF
w 728 4171 100 0 n#68 hwin.hwin#39.in 704 4160 800 4160 ecalcs.ecalcs#0.INPE
w 2408 4290 100 0 n#67 ecalcs.ecalcs#59.VAL 2112 4096 2272 4096 2272 4288 2592 4288 ecalcs.ecalcs#15.INPA
w 2392 3906 100 0 n#66 ecalcs.ecalcs#59.FLNK 2112 4128 2240 4128 2240 3904 2592 3904 ecalcs.ecalcs#15.SLNK
w 1512 4290 100 0 n#65 ecalcs.ecalcs#0.VAL 1088 4096 1248 4096 1248 4288 1824 4288 ecalcs.ecalcs#59.INPA
w 1416 3874 100 0 n#64 ecalcs.ecalcs#0.FLNK 1088 4128 1184 4128 1184 3872 1696 3872 1696 3904 1824 3904 ecalcs.ecalcs#59.SLNK
w 1768 4002 100 0 n#63 hwin.hwin#61.in 1760 4000 1824 4000 ecalcs.ecalcs#59.INPJ
w 1768 4034 100 0 n#62 hwin.hwin#60.in 1760 4032 1824 4032 ecalcs.ecalcs#59.INPI
w 1768 3234 100 0 n#57 hwin.hwin#55.in 1760 3232 1824 3232 ecalcs.ecalcs#47.INPJ
w 1768 3266 100 0 n#56 hwin.hwin#54.in 1760 3264 1824 3264 ecalcs.ecalcs#47.INPI
w 1512 3522 100 0 n#53 ecalcs.ecalcs#5.VAL 1088 3328 1248 3328 1248 3520 1824 3520 ecalcs.ecalcs#47.INPA
w 1480 3138 100 0 n#52 ecalcs.ecalcs#5.FLNK 1088 3360 1184 3360 1184 3136 1824 3136 ecalcs.ecalcs#47.SLNK
w 1416 3652 100 0 n#51 ecalcs.ecalcs#47.FLNK 2112 3360 2240 3360 2240 3648 640 3648 640 3904 800 3904 ecalcs.ecalcs#0.SLNK
w 2340 3816 100 0 n#48 ecalcs.ecalcs#47.VAL 2112 3328 2336 3328 2336 4256 2592 4256 ecalcs.ecalcs#15.INPB
w 734 4226 100 0 n#36 hwin.hwin#37.in 704 4224 800 4224 ecalcs.ecalcs#0.INPC
w 734 4194 100 0 n#35 hwin.hwin#38.in 704 4192 800 4192 ecalcs.ecalcs#0.INPD
w 734 3234 100 0 n#34 hwin.hwin#29.in 704 3232 800 3232 ecalcs.ecalcs#5.INPJ
w 734 3266 100 0 n#33 hwin.hwin#30.in 704 3264 800 3264 ecalcs.ecalcs#5.INPI
w 728 3202 100 0 n#32 hwin.hwin#28.in 704 3200 800 3200 ecalcs.ecalcs#5.INPK
w 728 3170 100 0 n#31 hwin.hwin#27.in 704 3168 800 3168 ecalcs.ecalcs#5.INPL
w 728 3298 100 0 n#22 hwin.hwin#26.in 704 3296 800 3296 ecalcs.ecalcs#5.INPH
w 728 3330 100 0 n#21 hwin.hwin#25.in 704 3328 800 3328 ecalcs.ecalcs#5.INPG
w 734 3394 100 0 n#20 hwin.hwin#23.in 704 3392 800 3392 ecalcs.ecalcs#5.INPE
w 734 3362 100 0 n#19 hwin.hwin#24.in 704 3360 800 3360 ecalcs.ecalcs#5.INPF
w 728 3426 100 0 n#13 hwin.hwin#11.in 704 3424 800 3424 ecalcs.ecalcs#5.INPD
w 728 3458 100 0 n#12 hwin.hwin#10.in 704 3456 800 3456 ecalcs.ecalcs#5.INPC
w 734 3522 100 0 n#9 hwin.hwin#6.in 704 3520 800 3520 ecalcs.ecalcs#5.INPA
w 734 3490 100 0 n#8 hwin.hwin#7.in 704 3488 800 3488 ecalcs.ecalcs#5.INPB
w 734 4290 100 0 n#4 hwin.hwin#1.in 704 4288 800 4288 ecalcs.ecalcs#0.INPA
w 734 4258 100 0 n#3 hwin.hwin#2.in 704 4256 800 4256 ecalcs.ecalcs#0.INPB
s 2864 2464 100 0 File:cssCellTemp
s 2864 2400 100 0 Temperature sensor processing
s 2624 2464 100 0 John Maclean
s 2624 2400 100 0 RGO Cambridge
[cell use]
use hwin 536 4248 100 0 hwin#1
xform 0 608 4288
p 240 4270 100 0 -1 val(in):$(top)ANB032:ExtTemp1
use hwin 536 4216 100 0 hwin#2
xform 0 608 4256
p 240 4238 100 0 -1 val(in):$(top)ANB037:ExtTemp1
use hwin 536 3480 100 0 hwin#6
xform 0 608 3520
p 240 3502 100 0 -1 val(in):$(top)ANB002:ExtTemp1
use hwin 536 3448 100 0 hwin#7
xform 0 608 3488
p 240 3470 100 0 -1 val(in):$(top)ANB004:ExtTemp1
use hwin 536 3384 100 0 hwin#11
xform 0 608 3424
p 240 3406 100 0 -1 val(in):$(top)ANB008:ExtTemp1
use hwin 536 3352 100 0 hwin#23
xform 0 608 3392
p 240 3374 100 0 -1 val(in):$(top)ANB010:ExtTemp1
use hwin 536 3320 100 0 hwin#24
xform 0 608 3360
p 240 3342 100 0 -1 val(in):$(top)ANB012:ExtTemp1
use hwin 536 3288 100 0 hwin#25
xform 0 608 3328
p 240 3310 100 0 -1 val(in):$(top)ANB088:ExtTemp1
use hwin 536 3256 100 0 hwin#26
xform 0 608 3296
p 240 3278 100 0 -1 val(in):$(top)ANB094:ExtTemp1
use hwin 536 3128 100 0 hwin#27
xform 0 608 3168
p 240 3150 100 0 -1 val(in):$(top)ANB117:ExtTemp1
use hwin 536 3160 100 0 hwin#28
xform 0 608 3200
p 240 3182 100 0 -1 val(in):$(top)ANB111:ExtTemp1
use hwin 536 3192 100 0 hwin#29
xform 0 608 3232
p 240 3214 100 0 -1 val(in):$(top)ANB106:ExtTemp1
use hwin 536 3224 100 0 hwin#30
xform 0 608 3264
p 240 3246 100 0 -1 val(in):$(top)ANB099:ExtTemp1
use hwin 536 3416 100 0 hwin#10
xform 0 608 3456
p 240 3438 100 0 -1 val(in):$(top)ANB006:ExtTemp1
use hwin 536 4184 100 0 hwin#37
xform 0 608 4224
p 240 4206 100 0 -1 val(in):$(top)ANB041:ExtTemp1
use hwin 536 4152 100 0 hwin#38
xform 0 608 4192
p 240 4174 100 0 -1 val(in):$(top)ANB044:ExtTemp1
use hwin 536 4120 100 0 hwin#39
xform 0 608 4160
p 240 4142 100 0 -1 val(in):$(top)ANB048:ExtTemp1
use hwin 536 4088 100 0 hwin#45
xform 0 608 4128
p 240 4110 100 0 -1 val(in):$(top)ANB053:ExtTemp1
use hwin 1592 3224 100 0 hwin#54
xform 0 1664 3264
p 1344 3246 100 0 -1 val(in):$(top)temperature
use hwin 1592 3192 100 0 hwin#55
xform 0 1664 3232
p 1392 3214 100 0 -1 val(in):$(top)simFull
use hwin 1592 3992 100 0 hwin#60
xform 0 1664 4032
p 1344 4014 100 0 -1 val(in):$(top)temperature
use hwin 1592 3960 100 0 hwin#61
xform 0 1664 4000
p 1392 3982 100 0 -1 val(in):$(top)simFull
use ecalcs 824 3816 100 0 ecalcs#0
xform 0 944 4080
p 848 3774 100 0 1 CALC:(A+B+C+D+E+F)/6
p 512 3966 100 0 0 EGU:C
p 960 3838 100 0 1 PREC:2
p 848 3806 100 0 1 SCAN:Passive
p 988 4336 100 1024 1 name:$(top)css:calcFloorTemp
use ecalcs 824 3048 100 0 ecalcs#5
xform 0 944 3312
p 848 3006 100 0 1 CALC:(A+B+C+D+E+F+G+H+I+J+K+L)/12
p 848 2974 100 0 1 EGU:C
p 848 2942 100 0 1 PREC:2
p 848 3038 100 0 1 SCAN:5 second
p 988 3568 100 1024 1 name:$(top)css:calcRoofTemp
use ecalcs 2616 3816 100 0 ecalcs#15
xform 0 2736 4080
p 2640 3774 100 0 1 CALC:(A+B)/2
p 2304 3966 100 0 0 EGU:C
p 2640 3742 100 0 1 PREC:2
p 2640 3806 100 0 1 SCAN:Passive
p 2780 4336 100 1024 1 name:$(top)css:meanCellTemp
use ecalcs 1848 3048 100 0 ecalcs#47
xform 0 1968 3312
p 1872 3006 100 0 1 CALC:J=0?A:I
p 1872 2974 100 0 1 EGU:C
p 1872 2942 100 0 1 PREC:2
p 1872 3038 100 0 1 SCAN:Passive
p 2012 3568 100 1024 1 name:$(top)css:cellRoofTemp
use ecalcs 1848 3816 100 0 ecalcs#59
xform 0 1968 4080
p 1872 3774 100 0 1 CALC:J=0?A:I
p 1872 3742 100 0 1 EGU:C
p 1872 3710 100 0 1 PREC:2
p 1872 3806 100 0 1 SCAN:Passive
p 2012 4336 100 1024 1 name:$(top)css:cellFloorTemp
use bc200tr 32 2184 -100 0 frame
xform 0 1712 3488
[comments]
