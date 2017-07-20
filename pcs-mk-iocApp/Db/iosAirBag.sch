[schematic2]
uniq 38
[tools]
[detail]
w 4968 3211 100 0 n#35 hwin.hwin#34.in 4992 3200 4992 3200 ecalcs.ecalcs#29.INPC
w 4968 3267 100 0 n#33 hwin.hwin#32.in 4992 3264 4992 3264 ecalcs.ecalcs#29.INPA
w 4744 2883 100 0 n#31 ecalcs.ecalcs#23.FLNK 4448 3104 4544 3104 4544 2880 4992 2880 ecalcs.ecalcs#29.SLNK
w 4728 3235 100 0 n#30 ecalcs.ecalcs#23.VAL 4448 3072 4512 3072 4512 3232 4992 3232 ecalcs.ecalcs#29.INPB
w 4136 3075 100 0 n#28 ecalcs.ecalcs#23.INPG 4160 3072 4160 3072 hwin.hwin#28.in
w 3976 3171 100 0 n#26 iosAirBagNode.iosAirBagNode#17.sensor 3808 3104 3840 3104 3840 3168 4160 3168 ecalcs.ecalcs#23.INPD
w 3992 3139 100 0 n#25 iosAirBagNode.iosAirBagNode#18.sensor 3808 2944 3872 2944 3872 3136 4160 3136 ecalcs.ecalcs#23.INPE
w 3900 2939 100 0 n#24 iosAirBagNode.iosAirBagNode#19.sensor 3808 2784 3904 2784 3904 3104 4160 3104 ecalcs.ecalcs#23.INPF
w 3900 3419 100 0 n#23 iosAirBagNode.iosAirBagNode#22.sensor 3808 3584 3904 3584 3904 3264 4160 3264 ecalcs.ecalcs#23.INPA
w 3992 3235 100 0 n#22 iosAirBagNode.iosAirBagNode#21.sensor 3808 3424 3872 3424 3872 3232 4160 3232 ecalcs.ecalcs#23.INPB
w 3976 3203 100 0 n#21 iosAirBagNode.iosAirBagNode#20.sensor 3808 3264 3840 3264 3840 3200 4160 3200 ecalcs.ecalcs#23.INPC
s 4288 3456 250 256 Pressure
s 4288 3520 250 256 Mean Air-bag
s 5552 2608 100 0 iosAirBag.sch
s 5328 2544 100 0 RGO Cambridge
s 5328 2592 100 0 Andrew Johnson
s 5312 4800 80 1536 $Id: iosAirBag.sch,v 1.5 2001/09/07 22:08:57 mbec Exp $
s 4096 4480 250 256 General I/O for Air-bag nodes
s 4752 4480 250 256 Seals
[cell use]
use hwin 3968 3031 100 0 hwin#28
xform 0 4064 3072
p 4064 3056 100 1280 -1 val(in):6
use hwin 4800 3223 100 0 hwin#32
xform 0 4896 3264
p 4896 3264 100 2048 -1 val(in):$(top)apss:bagArea
use hwin 4800 3159 100 0 hwin#34
xform 0 4896 3200
p 4896 3200 100 2048 -1 val(in):$(top)apssSeals:force
use ecalcs 4160 2791 100 0 ecalcs#23
xform 0 4304 3056
p 4160 2784 100 0 1 CALC:(A+B+C+D+E+F)/G
p 3953 3222 100 0 0 DESC:apss bag pressure 
p 4160 2720 100 0 1 EGU:N/cm^2
p 4320 2624 100 0 1 HHSV:MAJOR
p 4160 2656 100 0 1 HIGH:0.37
p 4160 2624 100 0 1 HIHI:0.4134
p 4160 2688 100 0 1 HOPR:0.45
p 4320 2656 100 0 1 HSV:MINOR
p 4320 2688 100 0 1 LOPR:0.00
p 4320 2720 100 0 1 PREC:4
p 4160 2752 100 0 1 SCAN:1 second
p 4288 3312 100 1024 -1 name:$(top)apssPressure
p 4128 3264 75 1280 -1 pproc(INPA):PP
p 4128 3232 75 1280 -1 pproc(INPB):PP
p 4128 3200 75 1280 -1 pproc(INPC):PP
p 4128 3168 75 1280 -1 pproc(INPD):PP
p 4128 3136 75 1280 -1 pproc(INPE):PP
p 4128 3104 75 1280 -1 pproc(INPF):PP
use ecalcs 4992 2791 100 0 ecalcs#29
xform 0 5136 3056
p 4992 2784 100 0 1 CALC:A*B+C
p 4992 2752 100 0 1 EGU:N
p 4704 2910 100 0 0 PREC:0
p 5104 3312 100 1024 -1 name:$(top)apssLoad
use iosAirBagNode 3472 3479 100 0 iosAirBagNode#22
xform 0 3648 3584
p 3504 3536 100 0 -1 seta:box 004
use iosAirBagNode 3472 3319 100 0 iosAirBagNode#21
xform 0 3648 3424
p 3504 3376 100 0 -1 seta:box 009
use iosAirBagNode 3472 3159 100 0 iosAirBagNode#20
xform 0 3648 3264
p 3504 3216 100 0 -1 seta:box 015
use iosAirBagNode 3472 2679 100 0 iosAirBagNode#19
xform 0 3648 2784
p 3504 2736 100 0 -1 seta:box 033
use iosAirBagNode 3472 2839 100 0 iosAirBagNode#18
xform 0 3648 2944
p 3504 2896 100 0 -1 seta:box 028
use iosAirBagNode 3472 2999 100 0 iosAirBagNode#17
xform 0 3648 3104
p 3504 3056 100 0 -1 seta:box 022
use iosAxGenIo 4256 3847 100 0 iosAxGenIo#5
xform 0 4384 4000
p 4336 3920 100 0 -1 seta:box 033
p 4336 3886 100 0 -1 setb:type PNB
use iosAxGenIo 3968 3847 100 0 iosAxGenIo#4
xform 0 4096 4000
p 4048 3920 100 0 -1 seta:box 028
p 4048 3886 100 0 -1 setb:type PNB
use iosAxGenIo 3680 3847 100 0 iosAxGenIo#3
xform 0 3808 4000
p 3760 3920 100 0 -1 seta:box 022
p 3760 3886 100 0 -1 setb:type PNB
use iosAxGenIo 4256 4135 100 0 iosAxGenIo#2
xform 0 4384 4288
p 4336 4208 100 0 -1 seta:box 015
p 4336 4174 100 0 -1 setb:type PNB
use iosAxGenIo 3968 4135 100 0 iosAxGenIo#1
xform 0 4096 4288
p 4048 4208 100 0 -1 seta:box 009
p 4048 4174 100 0 -1 setb:type PNB
use iosAxGenIo 3680 4135 100 0 iosAxGenIo#0
xform 0 3808 4288
p 3760 4208 100 0 -1 seta:box 004
p 3760 4174 100 0 -1 setb:type PNB
use iosAxGenIo 4608 4135 100 0 iosAxGenIo#6
xform 0 4736 4288
p 4688 4208 100 0 -1 seta:box 014
p 4688 4174 100 0 -1 setb:type PNB
use iosAxGenIo 4608 3847 100 0 iosAxGenIo#7
xform 0 4736 4000
p 4688 3920 100 0 -1 seta:box 041
p 4688 3886 100 0 -1 setb:type PNB
use bc200tr 2736 2328 -100 0 frame
xform 0 4416 3632
[comments]
