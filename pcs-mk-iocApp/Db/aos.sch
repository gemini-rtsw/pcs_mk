[schematic2]
uniq 22
[tools]
[detail]
w 2936 2763 100 0 n#1 ebis.ebis#69.VAL 2320 2752 3056 2752 esubs.esubs#17.INPJ
w 2936 2795 100 0 n#2 hwin.hwin#64.in 2864 2784 3056 2784 esubs.esubs#17.INPI
w 2936 2827 100 0 n#3 hwin.hwin#63.in 2864 2816 3056 2816 esubs.esubs#17.INPH
w 2968 4011 100 0 n#4 ebis.ebis#61.VAL 2928 4000 3056 4000 egenSub.egenSub#60.INPA
w 3512 2883 100 0 n#5 esubs.esubs#17.FLNK 3344 2880 3728 2880 ewaves.ewaves#45.SLNK
w 3412 3083 100 0 n#5 egenSub.egenSub#60.FLNK 3344 3296 3408 3296 3408 2880 junction
w 4248 2955 100 0 n#6 hwin.hwin#54.in 4272 2944 4272 2944 eevents.eevents#32.INP
w 2956 2555 100 0 n#7 ebis.ebis#72.VAL 2320 2496 2960 2496 2960 2624 3056 2624 esubs.esubs#17.SDIS
w 3704 2923 100 0 n#8 hwin.hwin#46.in 3728 2912 3728 2912 ewaves.ewaves#45.INP
w 2984 2667 100 0 n#9 estates.estates#43.FLNK 2960 2656 3056 2656 esubs.esubs#17.SLNK
w 2680 2643 100 0 n#10 hwin.hwin#38.in 2704 2640 2704 2640 estates.estates#43.SDIS
w 4248 2883 100 0 n#11 hwin.hwin#36.in 4272 2880 4272 2880 eevents.eevents#32.SDIS
w 4104 2915 100 0 n#12 ewaves.ewaves#45.FLNK 3984 2912 4272 2912 eevents.eevents#32.SLNK
w 2936 2851 100 0 n#13 hwin.hwin#26.in 2864 2848 3056 2848 esubs.esubs#17.INPG
w 2936 2883 100 0 n#14 hwin.hwin#22.in 2864 2880 3056 2880 esubs.esubs#17.INPF
w 2936 2915 100 0 n#15 hwin.hwin#21.in 2864 2912 3056 2912 esubs.esubs#17.INPE
w 2936 2955 100 0 n#16 hwin.hwin#27.in 2864 2944 3056 2944 esubs.esubs#17.INPD
w 2936 2979 100 0 n#17 hwin.hwin#24.in 2864 2976 3056 2976 esubs.esubs#17.INPC
w 2968 3011 100 0 n#18 esubs.esubs#17.INPB 3056 3008 2928 3008 2928 3040 2864 3040 hwin.hwin#20.in
w 2888 3139 100 0 n#19 hwin.hwin#18.in 2864 3136 2960 3136 2960 3040 3056 3040 esubs.esubs#17.INPA
w 4216 3659 100 0 n#20 hwin.hwin#14.in 4208 3648 4272 3648 eaos.eaos#16.DOL
w 4216 3947 100 0 n#21 hwin.hwin#12.in 4208 3936 4272 3936 eaos.eaos#11.DOL
s 2448 2768 100 0 mB[7]
s 2672 3520 100 0 input is used.
s 2672 3552 100 0 record selects which
s 2672 3584 100 0 in input C. The bi
s 2672 3616 100 0 array of 120 forces
s 2672 3648 100 0 in input B, or an
s 2672 3680 100 0 constant force value
s 2672 3712 100 0 Takes either a single
s 2672 3744 100 0 force demands at once.
s 2672 3776 100 0 to set all Pnumatic
s 2672 3808 100 0 Engineering control
s 4240 4432 80 1536 $Id: aos.sch,v 1.10 2001/09/07 22:08:44 mbec Exp $
s 4080 2688 100 0 schematic to process.
s 4080 2720 100 0 demand CANbus output records in iosAxPnuIo
s 4080 2752 100 0 This event triggers the pneumatic force
s 3616 2368 200 0 1 Second loop
s 4480 2176 150 0 Active Optics control
s 4480 2240 100 0 aos.sch
s 4016 4112 200 0 Pneumatic Load Cell
s 4016 4064 200 0 Simulator Parameters
s 4240 2240 100 0 Andrew Johnson
s 4240 2192 100 0 RGO, Cambridge
s 2384 2976 100 0 These parameters are
s 2384 2944 100 0 over-written with
s 2384 2912 100 0 values given in the
s 2384 2880 100 0 pvload parameter
s 2384 2848 100 0 definition file.
s 3872 3312 100 0 Outputs the sum of each zernike term
s 3872 3280 100 0 For display purposes only
[cell use]
use aosPreloadMon 2096 3863 100 0 aosPreloadMon#80
xform 0 2192 3960
use ebis 2064 2439 100 0 ebis#72
xform 0 2192 2512
p 1891 2587 100 0 0 DESC:aos control loop on/off
p 2144 2400 100 0 1 ONAM:ON
p 2144 2432 100 0 1 ZNAM:OFF
p 2176 2576 100 1024 -1 name:$(top)aosLoop
use ebis 2064 2695 100 0 ebis#69
xform 0 2192 2768
p 1891 2843 100 0 0 DESC:Baseline shape
p 2128 2656 100 0 1 ONAM:Parabola
p 2128 2688 100 0 1 ZNAM:Hyperbola
p 2176 2832 100 1024 -1 name:$(top)aoShape
use ebis 2672 3943 100 0 ebis#61
xform 0 2800 4016
p 2704 3904 100 0 1 ONAM:Array
p 2704 3936 100 0 1 ZNAM:Constant
p 2800 4080 100 1024 -1 name:$(top)aos:setFredType
use embbis 2048 3591 100 0 embbis#77
xform 0 2176 3664
p 2112 3552 100 0 1 ONST:Input Only
p 1984 3552 100 0 1 ONVL:1
p 2112 3520 100 0 1 TWST:None
p 1984 3520 100 0 1 TWVL:2
p 2112 3584 100 0 1 ZRST:Input & Output
p 1984 3584 100 0 1 ZRVL:0
p 2208 3744 100 1024 -1 name:$(top)aos:loadOffsets
use embbis 2064 3079 100 0 embbis#78
xform 0 2192 3152
p 2128 3040 100 0 1 ONST:On
p 2000 3040 100 0 1 ONVL:1
p 2128 2976 100 0 1 THST:Busy
p 2000 2976 100 0 1 THVL:3
p 2128 3008 100 0 1 TWST:Error
p 2000 3008 100 0 1 TWVL:2
p 2128 3072 100 0 1 ZRST:Off
p 2000 3072 100 0 1 ZRVL:0
p 2192 3216 100 1024 -1 name:$(top)aos:ctrlStatus
use estringins 2064 3239 100 0 estringins#73
xform 0 2192 3312
p 2208 3376 100 1024 -1 name:$(top)aos:ctrlStatusMsg
use egenSubC 3552 3239 100 0 egenSubC#71
xform 0 3696 3664
p 3264 3790 100 0 0 PREC:2
p 3600 3200 100 0 1 SNAM:aoZernikeSum
p 3712 4080 100 1024 -1 name:$(top)aos:ZernikeSum
use egenSub 3056 3239 100 0 egenSub#60
xform 0 3200 3664
p 3136 4032 100 1536 -1 FTA:SHORT
p 3136 3968 100 1536 -1 FTB:DOUBLE
p 3136 3904 100 1536 -1 FTC:DOUBLE
p 3136 3872 100 1536 -1 NOC:120
p 3088 3216 100 0 1 SNAM:aoSetFreduced
p 3200 4080 100 1024 -1 name:$(top)aos:setFreduced
use hwin 4080 2903 100 0 hwin#54
xform 0 4176 2944
p 4176 2928 100 1280 -1 val(in):$(aosEvent)
use hwin 3536 2871 100 0 hwin#46
xform 0 3632 2912
p 3457 2931 100 1280 -1 val(in):@*pFreduced[1]
use hwin 2512 2599 100 0 hwin#38
xform 0 2608 2640
p 2608 2624 100 1280 -1 val(in):$(top)simVSM
use hwin 4080 2839 100 0 hwin#36
xform 0 4176 2880
p 4176 2864 100 1280 -1 val(in):$(top)simFast
use hwin 4016 3607 100 0 hwin#14
xform 0 4112 3648
p 4019 3640 100 0 -1 val(in):1.0
use hwin 4016 3895 100 0 hwin#12
xform 0 4112 3936
p 4019 3928 100 0 -1 val(in):0.9
use hwin 2672 3095 100 0 hwin#18
xform 0 2768 3136
p 2768 3120 100 1280 -1 val(in):$(top)zenithAngle
use hwin 2672 2999 100 0 hwin#20
xform 0 2768 3040
p 2768 3024 100 1280 -1 val(in):$(top)temperature
use hwin 2672 2871 100 0 hwin#21
xform 0 2768 2912
p 2816 2928 75 2304 -1 desc:Force margin K
p 2688 2896 100 768 -1 val(in):1.1
use hwin 2672 2839 100 0 hwin#22
xform 0 2768 2880
p 2816 2896 75 2304 -1 desc:Net force zero
p 2688 2864 100 768 -1 val(in):1
use hwin 2672 2935 100 0 hwin#24
xform 0 2768 2976
p 2816 2992 75 2304 -1 desc:M1 Polishing temp
p 2688 2960 100 768 -1 val(in):0
use hwin 2672 2807 100 0 hwin#26
xform 0 2768 2848
p 2816 2864 75 2304 -1 desc:Net moment zero
p 2688 2832 100 768 -1 val(in):10
use hwin 2672 2903 100 0 hwin#27
xform 0 2768 2944
p 2816 2960 75 2304 -1 desc:Max reductions
p 2688 2928 100 768 -1 val(in):10
use hwin 2672 2775 100 0 hwin#63
xform 0 2768 2816
p 2816 2832 75 2304 -1 desc:mB[5]
p 2688 2800 100 768 -1 val(in):0
use hwin 2672 2743 100 0 hwin#64
xform 0 2768 2784
p 2816 2800 75 2304 -1 desc:mB[6]
p 2688 2768 100 768 -1 val(in):0
use ewaves 3728 2791 100 0 ewaves#45
xform 0 3856 2880
p 3735 2968 100 0 0 DESC:120 Actuator Forces
p 3728 2784 80 0 1 DTYP:Global Variable
p 3728 2752 100 0 1 EGU:N
p 3856 2720 100 0 1 FTVL:DOUBLE
p 3728 2720 100 0 1 NELM:120
p 3856 2752 100 0 1 PREC:2
p 3744 2960 100 0 -1 name:$(top)Freduced
use estates 2704 2583 100 0 estates#43
xform 0 2832 2656
p 2845 2745 100 0 0 DESC:Runs aoFastLoop at 1 Hz
p 2768 2560 100 0 1 SCAN:1 second
p 2736 2720 100 0 -1 name:$(top)aos:tick
use eevents 4272 2823 100 0 eevents#32
xform 0 4416 2912
p 4306 2988 100 0 0 DESC:Kick off output processing
p 4272 2992 100 0 -1 name:$(top)aos:trigger
use esubs 3056 2567 100 0 esubs#17
xform 0 3200 2832
p 2899 3019 100 0 0 DESC:Active Optics 1 second loop
p 3056 2432 100 0 1 DISV:0
p 2768 2750 100 0 0 EGU:Reductions
p 3216 2464 100 0 1 HHSV:MAJOR
p 3056 2496 100 0 1 HIGH:5
p 3216 2496 100 0 1 HIHI:8
p 3216 2528 100 0 1 HOPR:10
p 3056 2464 100 0 1 HSV:MINOR
p 3056 2560 100 0 1 INAM:nullSub
p 3056 2528 100 0 1 LOPR:0
p 3056 2496 100 0 0 LOW:0
p 2768 2974 100 0 0 SCAN:Passive
p 3216 2560 100 0 1 SNAM:aoFastLoop
p 3056 3088 100 0 -1 name:$(top)aoFastLoop
use eaos 4272 3527 100 0 eaos#16
xform 0 4400 3616
p 4052 3802 100 0 0 DESC:Pneumatic LC simulation Feedthrough
p 4400 3520 100 0 1 DRVH:1
p 4304 3520 100 0 1 DRVL:0
p 4240 3342 100 0 0 EGU:volts
p 4016 3438 100 0 0 EGUF:1
p 4016 3406 100 0 0 EGUL:0
p 4240 3726 100 0 0 HOPR:1
p 4016 3150 100 0 0 IVOV:0.01
p 4240 3694 100 0 0 LOPR:0
p 4304 3488 100 0 1 PREC:3
p 4272 3712 100 0 -1 name:$(top)aos:simFactor
use eaos 4272 3815 100 0 eaos#11
xform 0 4400 3904
p 4052 4090 100 0 0 DESC:Pneumatic LC simulation Feedback
p 4400 3808 100 0 1 DRVH:1
p 4304 3808 100 0 1 DRVL:0
p 4240 3630 100 0 0 EGU:volts
p 4016 3726 100 0 0 EGUF:1
p 4016 3694 100 0 0 EGUL:0
p 4240 4014 100 0 0 HOPR:1
p 4016 3438 100 0 0 IVOV:0.01
p 4240 3982 100 0 0 LOPR:0
p 4304 3776 100 0 1 PREC:3
p 4272 4000 100 0 -1 name:$(top)aos:simFeedback
[comments]
