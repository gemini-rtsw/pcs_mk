[schematic2]
uniq 31
[tools]
[detail]
w 1970 3392 100 0 n#30 eais.eais#26.VAL 1648 3008 1968 3008 1968 3728 2112 3728 ecalcs.ecalcs#5.INPD
w 1906 3600 100 0 n#29 eais.eais#25.VAL 1648 3392 1904 3392 1904 3760 2112 3760 ecalcs.ecalcs#5.INPC
w 1856 3794 100 0 n#28 eais.eais#22.VAL 1648 3792 2112 3792 ecalcs.ecalcs#5.INPB
w 1272 3058 100 0 n#27 hwin.hwin#11.in 1200 3056 1392 3056 eais.eais#26.INP
w 1272 3442 100 0 n#24 hwin.hwin#10.in 1200 3440 1392 3440 eais.eais#25.INP
w 1272 3842 100 0 n#23 hwin.hwin#7.in 1200 3840 1392 3840 eais.eais#22.INP
w 1906 4016 100 0 n#21 eais.eais#19.VAL 1648 4160 1904 4160 1904 3824 2112 3824 ecalcs.ecalcs#5.INPA
w 1272 4210 100 0 n#20 hwin.hwin#6.in 1200 4208 1392 4208 eais.eais#19.INP
s 2624 2400 100 0 RGO Cambridge
s 2624 2464 100 0 John Maclean
s 2864 2400 100 0 Temperature sensor processing
s 2864 2464 100 0 cssAirtemp.sch
[cell use]
use eais 1416 2952 100 0 eais#26
xform 0 1520 3024
p 1508 2944 100 1024 1 name:$(top)css:airTemp4
p 1408 2926 100 0 1 EGU:C
p 1408 2894 100 0 1 LINR:NO CONVERSION
p 1408 2862 100 0 1 SIML:$(top)simFull
p 1408 2830 100 0 1 SIOL:$(top)temperature
use eais 1416 3336 100 0 eais#25
xform 0 1520 3408
p 1508 3328 100 1024 1 name:$(top)css:airTemp3
p 1408 3310 100 0 1 EGU:C
p 1408 3278 100 0 1 LINR:NO CONVERSION
p 1408 3246 100 0 1 SIML:$(top)simFull
p 1408 3214 100 0 1 SIOL:$(top)temperature
use eais 1416 3736 100 0 eais#22
xform 0 1520 3808
p 1508 3728 100 1024 1 name:$(top)css:airTemp2
p 1408 3710 100 0 1 EGU:C
p 1408 3678 100 0 1 LINR:NO CONVERSION
p 1408 3646 100 0 1 SIML:$(top)simFull
p 1408 3614 100 0 1 SIOL:$(top)temperature
use eais 1416 4104 100 0 eais#19
xform 0 1520 4176
p 1508 4096 100 1024 1 name:$(top)css:airTemp1
p 1408 4078 100 0 1 EGU:C
p 1408 4046 100 0 1 LINR:NO CONVERSION
p 1408 4014 100 0 1 SIML:$(top)simFull
p 1408 3982 100 0 1 SIOL:$(top)temperature
use ecalcs 2136 3352 100 0 ecalcs#5
xform 0 2256 3616
p 1824 3502 100 0 0 EGU:C
p 2160 3342 100 0 1 SCAN:5 second
p 2300 3872 100 1024 1 name:$(top)css:meanAirTemp
p 2160 3310 100 0 1 CALC:(A+B+C+D)/4
p 2160 3278 100 0 1 PREC:2
p 2080 3824 75 1280 -1 pproc(INPA):PP
p 2080 3792 75 1280 -1 pproc(INPB):PP
p 2080 3760 75 1280 -1 pproc(INPC):PP
p 2080 3728 75 1280 -1 pproc(INPD):PP
use hwin 1032 3016 100 0 hwin#11
xform 0 1104 3056
p 736 3038 100 0 -1 val(in):$(top)ANB051:ExtTemp1
use hwin 1032 3400 100 0 hwin#10
xform 0 1104 3440
p 736 3422 100 0 -1 val(in):$(top)ANB046:ExtTemp1
use hwin 1032 3800 100 0 hwin#7
xform 0 1104 3840
p 736 3822 100 0 -1 val(in):$(top)ANB039:ExtTemp1
use hwin 1032 4168 100 0 hwin#6
xform 0 1104 4208
p 736 4190 100 0 -1 val(in):$(top)ANB034:ExtTemp1
use bc200tr 32 2184 -100 0 frame
xform 0 1712 3488
[comments]
