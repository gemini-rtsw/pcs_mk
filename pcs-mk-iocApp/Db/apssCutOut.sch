[schematic2]
uniq 18
[tools]
[detail]
w 3864 4843 100 0 n#1 eevents.eevents#40.FLNK 4128 4960 4192 4960 4192 4832 3584 4832 3584 4288 3840 4288 ecalcs.ecalcs#62.SLNK
w 3944 4779 100 0 n#2 ecalcs.ecalcs#62.VAL 4128 4480 4160 4480 4160 4768 3776 4768 3776 4672 3840 4672 ecalcs.ecalcs#62.INPA
w 3844 4635 100 2 n#3 hwin.hwin#63.in 3840 4640 3840 4640 ecalcs.ecalcs#62.INPB
w 2760 5147 100 0 n#4 efanouts.efanouts#53.LNK2 2656 5136 2912 5136 2912 4832 3168 4832 poll2event.poll2event#57.SLNK
w 2824 5179 100 0 n#5 efanouts.efanouts#53.LNK1 2656 5168 3040 5168 3040 5200 3168 5200 elongouts.elongouts#32.SLNK
w 2696 4683 100 0 n#6 ebis.ebis#29.FLNK 3104 4416 3104 4672 2336 4672 2336 5088 2416 5088 efanouts.efanouts#53.SLNK
w 3624 4939 100 0 n#7 poll2event.poll2event#57.FLNK 3456 4928 3840 4928 eevents.eevents#40.SLNK
w 3096 4395 100 0 n#8 ebis.ebis#29.VAL 3104 4384 3136 4384 3136 5168 3168 5168 elongouts.elongouts#32.SDIS
w 3128 4939 100 0 n#8 poll2event.poll2event#57.DOL 3168 4928 3136 4928 junction
w 3844 4955 100 2 n#9 hwin.hwin#41.in 3840 4960 3840 4960 eevents.eevents#40.INP
w 3468 5179 100 0 Freeze elongouts.elongouts#32.OUT 3424 5168 3584 5168 outhier.Out.p
w 3172 5227 100 2 n#10 hwin.hwin#37.in 3168 5232 3168 5232 elongouts.elongouts#32.DOL
w 2776 4443 100 0 n#11 esels.esels#1.VAL 2720 4368 2752 4368 2752 4432 2848 4432 ebis.ebis#29.INP
w 2760 4411 100 0 n#12 esels.esels#1.FLNK 2720 4400 2848 4400 ebis.ebis#29.SLNK
w 2408 4395 100 0 n#13 hwin.hwin#12.in 2432 4384 2432 4384 esels.esels#1.INPF
w 2414 4459 100 0 n#14 hwin.hwin#8.in 2432 4448 2432 4448 esels.esels#1.INPD
w 2414 4491 100 0 n#15 hwin.hwin#6.in 2432 4480 2432 4480 esels.esels#1.INPC
w 2414 4523 100 0 n#16 hwin.hwin#4.in 2432 4512 2432 4512 esels.esels#1.INPB
w 2414 4555 100 0 n#17 hwin.hwin#2.in 2432 4544 2432 4544 esels.esels#1.INPA
[cell use]
use hwin 2240 4503 100 0 hwin#2
xform 0 2336 4544
p 2336 4544 100 2048 -1 val(in):$(top)PNB004:binIn1
use hwin 2240 4471 100 0 hwin#4
xform 0 2336 4512
p 2336 4512 100 2048 -1 val(in):$(top)PNB009:binIn1
use hwin 2240 4439 100 0 hwin#6
xform 0 2336 4480
p 2336 4480 100 2048 -1 val(in):$(top)PNB015:binIn1
use hwin 2240 4407 100 0 hwin#8
xform 0 2336 4448
p 2336 4448 100 2048 -1 val(in):$(top)PNB022:binIn1
use hwin 2176 4375 100 0 hwin#10
xform 0 2272 4416
p 2272 4416 100 2048 -1 val(in):$(top)PNB028:binIn1
use hwin 2240 4343 100 0 hwin#12
xform 0 2336 4384
p 2336 4384 100 2048 -1 val(in):$(top)PNB033:binIn1
use hwin 2976 5191 100 0 hwin#37
xform 0 3072 5232
p 3072 5232 100 2048 -1 val(in):0
use hwin 3648 4919 100 0 hwin#41
xform 0 3744 4960
p 3728 4960 100 2048 -1 val(in):$(overTravelEvent)
use hwin 3648 4599 100 0 hwin#63
xform 0 3744 4640
p 3744 4640 100 2048 -1 val(in):1
use ecalcs 3840 4199 100 0 ecalcs#62
xform 0 3984 4464
p 3936 4448 100 0 1 CALC:A+B
p 4000 4720 100 1024 -1 name:$(top)cmd:overtravel
use elongouts 3168 5111 100 0 elongouts#32
xform 0 3296 5200
p 3232 5104 100 0 1 DISV:0
p 3296 5280 100 1024 -1 name:$(top)apss:cutOutOut
p 3424 5168 75 768 -1 pproc(OUT):PP
use poll2event 3168 4663 100 0 poll2event#57
xform 0 3312 4840
p 3216 4736 100 0 -1 set1:top $(top)apssOvertravel:
use efanouts 2416 4951 100 0 efanouts#53
xform 0 2536 5104
p 2272 5070 100 0 0 SELM:All
p 2528 4944 100 1024 -1 name:$(top)apss:cutOutFan
use eevents 3840 4839 100 0 eevents#40
xform 0 3984 4928
p 3952 4816 100 0 0 DISV:1
p 3968 5024 100 1024 1 name:$(top)apss:overtravelevent
use outhier 3552 5127 100 0 Out
xform 0 3568 5168
use ebis 2848 4327 100 0 ebis#29
xform 0 2976 4400
p 2675 4475 100 0 0 DESC:APSS cut out status
p 2912 4256 100 0 1 ONAM:Triggered
p 3104 4256 100 0 1 OSV:MAJOR
p 2912 4288 100 0 1 ZNAM:OK
p 3104 4288 100 0 1 ZSV:NO_ALARM
p 2960 4320 100 1024 -1 name:$(top)apss:cutOut
use esels 2432 4087 100 0 esels#1
xform 0 2576 4352
p 2225 4550 100 0 0 DESC:Select highest
p 2464 4016 100 0 1 SCAN:1 second
p 2464 4048 100 0 1 SELM:High Signal
p 2544 4080 100 1024 -1 name:$(top)apss:cutOutSel
use eborderB 1888 3815 100 0 eborderB#0
xform 0 3168 4640
p 3664 3968 100 768 -1 author:$Author: gemvx $
p 3888 4016 200 768 -1 file:$RCSfile: apssCutOut.sch,v $
[comments]
