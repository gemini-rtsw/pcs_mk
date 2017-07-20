[schematic2]
uniq 40
[tools]
[detail]
w 4784 3587 100 0 n#39 esels.esels#19.VAL 4704 3520 4736 3520 4736 3584 4880 3584 ebos.ebos#37.DOL
w 4768 3555 100 0 n#38 esels.esels#19.FLNK 4704 3552 4880 3552 ebos.ebos#37.SLNK
w 3972 2811 100 0 n#36 ecalcs.ecalcs#16.VAL 3696 2192 3968 2192 3968 3440 4416 3440 esels.esels#19.INPI
w 3908 3163 100 0 n#35 ecalcs.ecalcs#11.VAL 3696 2864 3904 2864 3904 3472 4416 3472 esels.esels#19.INPH
w 4136 3515 100 0 n#34 ecalcs.ecalcs#0.VAL 3696 3536 3904 3536 3904 3504 4416 3504 esels.esels#19.INPG
w 4104 3323 100 0 n#33 ecalcs.ecalcs#0.FLNK 3696 3568 3840 3568 3840 3312 4416 3312 esels.esels#19.SLNK
w 4384 3547 100 0 n#32 hwin.hwin#31.in 4400 3536 4416 3536 esels.esels#19.INPF
w 4384 3579 100 0 n#29 hwin.hwin#30.in 4400 3568 4416 3568 esels.esels#19.INPE
w 4384 3611 100 0 n#28 hwin.hwin#27.in 4400 3600 4416 3600 esels.esels#19.INPD
w 4384 3643 100 0 n#25 hwin.hwin#26.in 4400 3632 4416 3632 esels.esels#19.INPC
w 4384 3675 100 0 n#24 hwin.hwin#23.in 4400 3664 4416 3664 esels.esels#19.INPB
w 4384 3707 100 0 n#22 hwin.hwin#21.in 4400 3696 4416 3696 esels.esels#19.INPA
w 3456 3147 100 0 n#18 ecalcs.ecalcs#11.FLNK 3696 2896 3728 2896 3728 3136 3232 3136 3232 3344 3408 3344 ecalcs.ecalcs#0.SLNK
w 3456 2475 100 0 n#17 ecalcs.ecalcs#16.FLNK 3696 2224 3728 2224 3728 2464 3232 2464 3232 2672 3408 2672 ecalcs.ecalcs#11.SLNK
w 3126 2971 100 0 n#8 ecalcs.ecalcs#11.INPD 3408 2960 2880 2960 junction
w 2884 2851 100 0 n#8 junction 2880 3424 2880 2288 3408 2288 ecalcs.ecalcs#16.INPD
w 3126 3635 100 0 n#8 hwin.hwin#4.in 2816 3424 2880 3424 2880 3632 3408 3632 ecalcs.ecalcs#0.INPD
w 3142 2907 100 0 n#9 ecalcs.ecalcs#11.INPF 3408 2896 2912 2896 junction
w 2916 2787 100 0 n#9 junction 2912 3360 2912 2224 3408 2224 ecalcs.ecalcs#16.INPF
w 3142 3571 100 0 n#9 hwin.hwin#5.in 2816 3360 2912 3360 2912 3568 3408 3568 ecalcs.ecalcs#0.INPF
w 3152 2843 100 0 n#10 ecalcs.ecalcs#11.INPH 3408 2832 2944 2832 junction
w 2948 2723 100 0 n#10 junction 2944 3296 2944 2160 3408 2160 ecalcs.ecalcs#16.INPH
w 3152 3507 100 0 n#10 hwin.hwin#7.in 2816 3296 2944 3296 2944 3504 3408 3504 ecalcs.ecalcs#0.INPH
w 3358 2395 100 0 n#14 hwin.hwin#15.in 3344 2384 3408 2384 ecalcs.ecalcs#16.INPA
w 3358 3067 100 0 n#13 hwin.hwin#12.in 3344 3056 3408 3056 ecalcs.ecalcs#11.INPA
w 3358 3739 100 0 n#2 hwin.hwin#1.in 3344 3728 3408 3728 ecalcs.ecalcs#0.INPA
s 2544 3296 100 0 engStop
s 2576 3360 100 0 done
s 2544 3424 100 0 stopped
s 5248 1632 100 0 author: J.F.Maclean
s 5248 1696 100 0 file: pssMotsBusy.sch
[cell use]
use ebos 4880 3463 100 0 ebos#37
xform 0 5008 3552
p 4896 3360 100 0 1 OMSL:closed_loop
p 4896 3392 100 0 1 ONAM:BUSY
p 5104 3392 100 0 1 OSV:MINOR
p 4896 3424 100 0 1 ZNAM:STOPPED
p 5104 3424 100 0 1 ZSV:NO_ALARM
p 4992 3456 100 1024 1 name:$(top)pss:MotorsReady
use hwin 4208 3495 100 0 hwin#31
xform 0 4304 3536
p 4304 3536 100 2048 -1 val(in):$(top)pss:sector6Ready
use hwin 4208 3527 100 0 hwin#30
xform 0 4304 3568
p 4304 3568 100 2048 -1 val(in):$(top)pss:sector5Ready
use hwin 4208 3559 100 0 hwin#27
xform 0 4304 3600
p 4304 3600 100 2048 -1 val(in):$(top)pss:sector4Ready
use hwin 4208 3591 100 0 hwin#26
xform 0 4304 3632
p 4304 3632 100 2048 -1 val(in):$(top)pss:sector3Ready
use hwin 4208 3623 100 0 hwin#23
xform 0 4304 3664
p 4304 3664 100 2048 -1 val(in):$(top)pss:sector2Ready
use hwin 4208 3655 100 0 hwin#21
xform 0 4304 3696
p 4304 3696 100 2048 -1 val(in):$(top)pss:sector1Ready
use hwin 3152 2343 100 0 hwin#15
xform 0 3248 2384
p 3248 2384 100 2048 -1 val(in):$(top)MCB001:M1:Moving
use hwin 3152 3015 100 0 hwin#12
xform 0 3248 3056
p 3248 3056 100 2048 -1 val(in):$(top)MCB036:M1:Moving
use hwin 2624 3255 100 0 hwin#7
xform 0 2720 3296
p 2720 3296 100 2048 -1 val(in):6
use hwin 2624 3319 100 0 hwin#5
xform 0 2720 3360
p 2720 3360 100 2048 -1 val(in):2
use hwin 2624 3383 100 0 hwin#4
xform 0 2720 3424
p 2720 3424 100 2048 -1 val(in):0
use hwin 3152 3687 100 0 hwin#1
xform 0 3248 3728
p 3248 3728 100 2048 -1 val(in):$(top)MCB035:M2:Moving
use esels 4416 3239 100 0 esels#19
xform 0 4560 3504
p 4448 3184 100 0 1 SELM:High Signal
p 4560 3216 100 1024 1 name:$(top)pss:motStatConv
use ecalcs 3408 1911 100 0 ecalcs#16
xform 0 3552 2176
p 3408 1872 100 0 1 CALC:!((A=D)||(A=F)||(A=H))
p 3408 1840 100 0 1 SCAN:1 second
p 3520 1904 100 1024 1 name:$(top)pss:X-DefReady
use ecalcs 3408 2583 100 0 ecalcs#11
xform 0 3552 2848
p 3408 2544 100 0 1 CALC:!((A=D)||(A=F)||(A=H))
p 3408 2512 100 0 1 SCAN:Passive
p 3520 2576 100 1024 1 name:$(top)pss:Lat1Ready
use ecalcs 3408 3255 100 0 ecalcs#0
xform 0 3552 3520
p 3408 3216 100 0 1 CALC:!((A=D)||(A=F)||(A=H))
p 3408 3184 100 0 1 SCAN:Passive
p 3520 3248 100 1024 1 name:$(top)pss:Lat2Ready
use bc200tr 2432 1416 -100 0 frame
xform 0 4112 2720
[comments]
