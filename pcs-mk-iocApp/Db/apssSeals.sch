[schematic2]
uniq 228
[tools]
[detail]
w 2642 3851 100 0 n#227 hwin.hwin#226.in 2592 3840 2752 3840 ecalcs.ecalcs#199.INPE
w 2642 3755 100 0 n#225 hwin.hwin#185.in 2592 3744 2752 3744 ecalcs.ecalcs#199.INPH
w 2642 3787 100 0 n#224 hwin.hwin#197.in 2592 3776 2752 3776 ecalcs.ecalcs#199.INPG
w 2642 3819 100 0 n#223 hwin.hwin#222.in 2592 3808 2752 3808 ecalcs.ecalcs#199.INPF
w 2642 3883 100 0 n#221 hwin.hwin#200.in 2592 3872 2752 3872 ecalcs.ecalcs#199.INPD
w 2642 3915 100 0 n#220 hwin.hwin#218.in 2592 3904 2752 3904 ecalcs.ecalcs#199.INPC
w 2642 3947 100 0 n#219 hwin.hwin#217.in 2592 3936 2752 3936 ecalcs.ecalcs#199.INPB
w 1346 3363 100 0 n#216 estates.estates#40.FLNK 1280 3360 1472 3360 ecalcs.ecalcs#0.SLNK
w 2610 3587 100 0 n#215 apssOuter.apssOuter#213.FLNK 2528 3584 2752 3584 ecalcs.ecalcs#199.SLNK
w 2210 3595 100 0 n#214 apssInner.apssInner#212.FLNK 2208 3584 2272 3584 apssOuter.apssOuter#213.SLNK
w 2642 3971 100 0 n#205 ecalcs.ecalcs#199.INPA 2752 3968 2592 3968 hwin.hwin#204.in
w 1442 3659 100 0 n#167 hwin.hwin#166.in 1472 3648 1472 3648 ecalcs.ecalcs#0.INPD
w 1454 3747 100 0 n#2 hwin.hwin#1.in 1472 3744 1472 3744 ecalcs.ecalcs#0.INPA
w 1454 3715 100 0 n#4 hwin.hwin#3.in 1472 3712 1472 3712 ecalcs.ecalcs#0.INPB
w 1454 3683 100 0 n#6 hwin.hwin#5.in 1472 3680 1472 3680 ecalcs.ecalcs#0.INPC
w 1832 3587 100 0 n#56 ecalcs.ecalcs#0.FLNK 1760 3584 1952 3584 apssInner.apssInner#212.SLNK
w 1000 3347 100 0 n#42 hwin.hwin#41.in 1024 3344 1024 3344 estates.estates#40.SDIS
s 2912 4896 80 1536 $Id: apssSeals.sch,v 1.5 2001/09/07 22:08:47 mbec Exp $
s 3152 2640 100 0 Inner & Outer seals
s 3152 2704 100 0 apssSeals.sch
s 2928 2640 100 0 RGO Cambridge
s 2928 2688 100 0 Andrew Johnson
[cell use]
use hwin 2400 3799 100 0 hwin#226
xform 0 2496 3840
p 2496 3840 100 2048 -1 val(in):$(top)apssSeals:outerPressure
use hwin 2400 3767 100 0 hwin#222
xform 0 2496 3808
p 2544 3808 75 768 -1 desc:so
p 2496 3808 100 2048 -1 val(in):$(top)apssSeals:Po.B
use hwin 2400 3863 100 0 hwin#218
xform 0 2496 3904
p 2544 3904 75 768 -1 desc:mi
p 2496 3904 100 2048 -1 val(in):$(top)apssSeals:Pi.A
use hwin 2400 3895 100 0 hwin#217
xform 0 2496 3936
p 2544 3936 75 768 -1 desc:si
p 2496 3936 100 2048 -1 val(in):$(top)apssSeals:Pi.B
use hwin 1280 3785 100 0 hwin#1
xform 6 1376 3744
p 1376 3744 100 2048 -1 val(in):$(top)apss:mirrorWeight
use hwin 1280 3753 100 0 hwin#3
xform 6 1376 3712
p 1376 3712 100 2048 -1 val(in):$(top)zenithAngle
use hwin 1280 3721 100 0 hwin#5
xform 6 1376 3680
p 1376 3680 100 2048 -1 val(in):$(top)apss:loadRatio
use hwin 832 3303 100 0 hwin#41
xform 0 928 3344
p 928 3328 100 1280 -1 val(in):$(top)simVSM
use hwin 1280 3607 100 0 hwin#166
xform 0 1376 3648
p 1376 3648 100 2048 -1 val(in):$(top)apss:bagArea
use hwin 2400 3703 100 0 hwin#185
xform 0 2496 3744
p 2528 3744 75 768 -1 desc:Seal length (cm)
p 2496 3744 100 2048 -1 val(in):2450
use hwin 2400 3735 100 0 hwin#197
xform 0 2496 3776
p 2544 3776 75 768 -1 desc:mo
p 2414 3736 100 0 0 primitive:hwin
p 2496 3776 100 2048 -1 val(in):$(top)apssSeals:Po.A
use hwin 2400 3831 100 0 hwin#200
xform 0 2496 3872
p 2528 3872 75 768 -1 desc:Seal length (cm)
p 2496 3872 100 2048 -1 val(in):440
use hwin 2400 3927 100 0 hwin#204
xform 0 2496 3968
p 2496 3968 100 2048 -1 val(in):$(top)apssSeals:innerPressure
use apssOuter 2272 3463 100 0 apssOuter#213
xform 0 2400 3552
use apssInner 1952 3463 100 0 apssInner#212
xform 0 2080 3552
use ecalcs 1472 3271 100 0 ecalcs#0
xform 0 1616 3536
p 1472 3264 100 0 1 CALC:A*(COS(D2R*B)-C)/D
p 1472 3232 100 0 1 EGU:N/cm^2
p 1472 3200 100 0 1 PREC:4
p 1600 3792 100 1024 -1 name:$(top)apssSeals:P1
use ecalcs 2752 3495 100 0 ecalcs#199
xform 0 2896 3760
p 2816 3488 100 0 1 CALC:(A-B)*D/C+(E-F)*H/G
p 2545 3926 100 0 0 DESC:force on M1 due to seals
p 2816 3456 100 0 1 EGU:N
p 2816 3424 100 0 1 PREC:3
p 2848 4000 100 1024 -1 name:$(top)apssSeals:force
use estates 1024 3287 100 0 estates#40
xform 0 1152 3360
p 1088 3280 100 0 1 SCAN:2 second
p 1152 3424 100 1024 -1 name:$(top)apssSeals:tick
use bc200tr 336 2424 -100 0 frame
xform 0 2016 3728
[comments]
