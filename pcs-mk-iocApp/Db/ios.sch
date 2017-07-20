[schematic2]
uniq 33
[tools]
[detail]
w 4484 2779 100 2 n#32 hwin.hwin#31.in 4480 2784 4480 2784 ecalcs.MCBmodes.INPF
w 4484 2811 100 2 n#30 hwin.hwin#29.in 4480 2816 4480 2816 ecalcs.MCBmodes.INPE
w 4484 2843 100 2 n#28 hwin.hwin#27.in 4480 2848 4480 2848 ecalcs.MCBmodes.INPD
w 4484 2875 100 2 n#26 hwin.hwin#25.in 4480 2880 4480 2880 ecalcs.MCBmodes.INPC
w 4484 2907 100 2 n#24 hwin.hwin#23.in 4480 2912 4480 2912 ecalcs.MCBmodes.INPB
w 4484 2939 100 2 n#22 hwin.hwin#21.in 4480 2944 4480 2944 ecalcs.MCBmodes.INPA
w 5156 3387 100 2 n#19 hwin.hwin#18.in 5152 3392 5152 3392 ecalcs.NBmodes.INPD
w 5156 3419 100 2 n#17 hwin.hwin#16.in 5152 3424 5152 3424 ecalcs.NBmodes.INPC
w 5156 3451 100 2 n#15 hwin.hwin#14.in 5152 3456 5152 3456 ecalcs.NBmodes.INPB
w 5156 3483 100 2 n#13 hwin.hwin#12.in 5152 3488 5152 3488 ecalcs.NBmodes.INPA
s 5248 4720 80 1536 $Id: ios.sch,v 1.4 2005/06/09 21:28:12 gemvx Exp $
s 5248 2464 100 0 RGO, Cambridge
s 5248 2528 100 0 Andrew Johnson
s 5472 2528 100 0 ios.sch
s 5504 2464 100 0 Input/Output subsystem
[cell use]
use hwin 4288 2743 100 0 hwin#31
xform 0 4384 2784
p 4384 2784 100 2048 -1 val(in):$(top)MCB032:mode
use hwin 4288 2775 100 0 hwin#29
xform 0 4384 2816
p 4384 2816 100 2048 -1 val(in):$(top)MCB031:mode
use hwin 4288 2807 100 0 hwin#27
xform 0 4384 2848
p 4384 2848 100 2048 -1 val(in):$(top)MCB027:mode
use hwin 4288 2839 100 0 hwin#25
xform 0 4384 2880
p 4384 2880 100 2048 -1 val(in):$(top)MCB010:mode
use hwin 4288 2871 100 0 hwin#23
xform 0 4384 2912
p 4384 2912 100 2048 -1 val(in):$(top)MCB006:mode
use hwin 4288 2903 100 0 hwin#21
xform 0 4384 2944
p 4384 2944 100 2048 -1 val(in):$(top)MCB005:mode
use ecalcs 4688 2944 100 0 MCBmodes
xform 0 4624 2736
p 4656 2576 100 0 1 CALC:A+B+C+D+E+F
p 4608 2944 100 0 -1 PV:$(top)
p 4656 2544 100 0 1 SCAN:1 second
use hwin 4960 3415 100 0 hwin#14
xform 0 5056 3456
p 5056 3456 100 2048 -1 val(in):$(top)LNBmodes
use hwin 4960 3447 100 0 hwin#12
xform 0 5056 3488
p 5056 3488 100 2048 -1 val(in):$(top)ANBmodes
use hwin 4960 3383 100 0 hwin#16
xform 0 5056 3424
p 5056 3424 100 2048 -1 val(in):$(top)SGBmodes
use hwin 4960 3351 100 0 hwin#18
xform 0 5056 3392
p 5056 3392 100 2048 -1 val(in):$(top)MCBmodes
use ecalcs 5360 3488 100 0 NBmodes
xform 0 5296 3280
p 5328 3120 100 0 1 CALC:A+B+C+D
p 5280 3488 100 0 -1 PV:$(top)
p 5328 3088 100 0 1 SCAN:1 second
use iosPositionSensors 4048 3047 100 0 iosPositionSensors#10
xform 0 4208 3216
use iosAirBag 4544 3815 100 0 iosAirBag#7
xform 0 4704 3984
use iosLatHydraulic 4056 3816 100 0 iosLatHydraulic#8
xform 0 4192 3984
use iosMotValves 4104 3448 100 0 iosMotValves#7
xform 0 4208 3600
use iosAxPreload 3544 2680 100 0 iosAxPreload#6
xform 0 3680 2848
use iosAxGeneral 3544 3048 100 0 iosAxGeneral#5
xform 0 3680 3216
use iosAxHydraulic 3488 3463 100 0 iosAxHydraulic#4
xform 0 3680 3600
use iosAxPneumatic 3568 3919 100 0 iosAxPneumatic#3
xform 0 3680 3984
use iosStrainGauges 5080 3816 100 0 iosStrainGauges#9
xform 0 5216 3984
use bc200tr 2672 2248 -100 0 frame
xform 0 4352 3552
[comments]
