[schematic2]
uniq 7
[tools]
[detail]
w 2254 3138 100 0 n#6 hwin.hwin#5.in 2240 3136 2304 3136 ecalcs.ecalcs#0.SDIS
w 2254 3554 100 0 n#4 hwin.hwin#1.in 2240 3552 2304 3552 ecalcs.ecalcs#0.INPA
w 2254 3522 100 0 n#3 hwin.hwin#2.in 2240 3520 2304 3520 ecalcs.ecalcs#0.INPB
s 1600 3456 100 0 SG range / zenithAngle range
s 1744 3424 100 0 0x3fff/90 = 182
s 2624 2400 100 0 RGO Cambridge
s 2624 2464 100 0 John Maclean
s 2848 2464 100 0 File: cssStrainGauges.sch
s 2848 2400 100 0 Strain Gauge processing
[cell use]
use hwin 2072 3096 100 0 hwin#5
xform 0 2144 3136
p 1872 3118 100 0 -1 val(in):$(top)simFull
use hwin 2072 3480 100 0 hwin#2
xform 0 2144 3520
p 1984 3502 100 0 -1 val(in):182
use hwin 2072 3512 100 0 hwin#1
xform 0 2144 3552
p 1824 3550 100 0 -1 val(in):$(top)zenithAngle
use ecalcs 2328 3080 100 0 ecalcs#0
xform 0 2448 3344
p 2416 3072 100 1024 1 name:$(top)css:simStrain
p 2368 3038 100 0 1 CALC:A*B
p 2368 2974 100 0 1 SCAN:1 second
p 2368 3006 100 0 1 DISV:0
use bc200tr 32 2184 -100 0 frame
xform 0 1712 3488
[comments]
