[schematic2]
uniq 34
[tools]
[detail]
w 3604 2795 100 2 n#33 hwin.hwin#32.in 3600 2800 3600 2800 elongouts.elongouts#31.DOL
w 3872 2811 100 0 n#14 elongouts.elongouts#31.FLNK 3856 2800 3936 2800 3936 2432 junction
w 3872 2091 100 0 n#14 elongouts.elongouts#27.FLNK 3856 2080 3936 2080 3936 2432 junction
w 3579 2132 100 0 n#29 hwin.hwin#28.in 3568 2080 3600 2080 elongouts.elongouts#27.DOL
w 3696 2443 100 0 n#14 elongouts.elongouts#4.FLNK 3184 2432 4256 2432 eseqs.eseqs#12.SLNK
w 3224 2091 100 0 n#14 elongouts.elongouts#9.FLNK 3184 2080 3312 2080 3312 2432 junction
w 3316 2611 100 0 n#14 elongouts.elongouts#1.FLNK 3184 2800 3312 2800 3312 2432 junction
w 4580 2683 100 2 n#26 hwout.hwout#25.outp 4576 2688 4576 2688 eseqs.eseqs#12.LNK3
w 4260 2683 100 2 n#24 hwin.hwin#23.in 4256 2688 4256 2688 eseqs.eseqs#12.DOL3
w 4580 2715 100 2 n#22 hwout.hwout#21.outp 4576 2720 4576 2720 eseqs.eseqs#12.LNK2
w 4580 2747 100 2 n#20 hwout.hwout#19.outp 4576 2752 4576 2752 eseqs.eseqs#12.LNK1
w 4260 2715 100 2 n#18 hwin.hwin#17.in 4256 2720 4256 2720 eseqs.eseqs#12.DOL2
w 4260 2747 100 2 n#16 hwin.hwin#15.in 4256 2752 4256 2752 eseqs.eseqs#12.DOL1
w 2894 2091 100 0 n#7 hwin.hwin#8.in 2896 2080 2928 2080 elongouts.elongouts#9.DOL
w 2894 2443 100 0 n#6 hwin.hwin#5.in 2896 2432 2928 2432 elongouts.elongouts#4.DOL
w 2894 2811 100 0 n#3 hwin.hwin#2.in 2896 2800 2928 2800 elongouts.elongouts#1.DOL
s 4336 2208 100 0 any pending moves held by the MCBs
s 4336 2240 100 0 send STOP to motors twice to cancel
s 4544 2368 100 0 turn PSS loop off
s 4544 2336 100 0 stop and disable all motors
[cell use]
use hwin 3408 2759 100 0 hwin#32
xform 0 3504 2800
p 3504 2800 100 2048 -1 val(in):0
use elongouts 3600 2679 100 0 elongouts#31
xform 0 3728 2768
p 3648 2624 100 0 1 EVNT:$(LCoverloadEvent)
p 3648 2592 100 0 1 OMSL:closed_loop
p 3648 2656 100 0 1 SCAN:Event
p 3728 2864 100 1024 -1 name:$(top)pss:LCoverloadIlock
p 3744 2736 75 768 -1 pproc(OUT):PP
use hwin 4064 2647 100 0 hwin#23
xform 0 4160 2688
p 4160 2688 100 2048 -1 val(in):0
use hwin 2704 2759 100 0 hwin#2
xform 0 2800 2800
p 2800 2800 100 2048 -1 val(in):0
use hwin 2704 2391 100 0 hwin#5
xform 0 2800 2432
p 2800 2432 100 2048 -1 val(in):0
use hwin 2704 2039 100 0 hwin#8
xform 0 2800 2080
p 2800 2080 100 2048 -1 val(in):0
use hwin 4064 2711 100 0 hwin#15
xform 0 4160 2752
p 4160 2752 100 2048 -1 val(in):0
use hwin 4064 2679 100 0 hwin#17
xform 0 4160 2720
p 4160 2720 100 2048 -1 val(in):0
use hwin 3376 2039 100 0 hwin#28
xform 0 3472 2080
p 3472 2080 100 2048 -1 val(in):0
use elongouts 2928 2679 100 0 elongouts#1
xform 0 3056 2768
p 2813 3113 100 0 0 DESC:Detects estop
p 2992 2624 100 0 1 EVNT:$(estopEvent)
p 2992 2592 100 0 1 OMSL:closed_loop
p 2992 2656 100 0 1 SCAN:Event
p 3072 2864 100 1024 -1 name:$(top)pss:eStopIlock
p 3184 2736 75 768 -1 pproc(OUT):PP
use elongouts 2928 2311 100 0 elongouts#4
xform 0 3056 2400
p 2813 2745 100 0 0 DESC:Detects estop
p 2992 2256 100 0 1 EVNT:$(quakeEvent)
p 2992 2224 100 0 1 OMSL:closed_loop
p 2992 2288 100 0 1 SCAN:Event
p 3072 2496 100 1024 -1 name:$(top)pss:quakelock
p 3184 2368 75 768 -1 pproc(OUT):PP
use elongouts 2928 1959 100 0 elongouts#9
xform 0 3056 2048
p 2813 2393 100 0 0 DESC:Detects estop
p 2992 1904 100 0 1 EVNT:$(serviceEvent)
p 2992 1872 100 0 1 OMSL:closed_loop
p 2992 1936 100 0 1 SCAN:Event
p 3072 2144 100 1024 -1 name:$(top)pss:serviceIlock
p 3184 2016 75 768 -1 pproc(OUT):PP
use elongouts 3600 1959 100 0 elongouts#27
xform 0 3728 2048
p 3664 1904 100 0 1 EVNT:$(overTravelEvent)
p 3664 1872 100 0 1 OMSL:closed_loop
p 3664 1936 100 0 1 SCAN:Event
p 3728 2128 100 1024 -1 name:$(top)pss:overTravelIlock
p 3856 2016 75 768 -1 pproc(OUT):PP
use hwout 4576 2647 100 0 hwout#25
xform 0 4672 2688
p 4672 2688 100 1536 -1 val(outp):$(top)pss:eStop.PROC .PP .NMS
use hwout 4576 2711 100 0 hwout#19
xform 0 4672 2752
p 4672 2752 100 1536 -1 val(outp):$(top)pssOn.VAL .PP .NMS
use hwout 4576 2679 100 0 hwout#21
xform 0 4672 2720
p 4672 2720 100 1536 -1 val(outp):$(top)pss:eStop.PROC .PP .NMS
use eseqs 4256 2343 100 0 eseqs#12
xform 0 4416 2592
p 3902 2889 100 0 0 DESC:Propagate pss interlock
p 4368 2288 100 0 1 DLY3:1.5
p 4368 2336 100 1024 -1 name:$(top)pss:interlockSeq
p 4592 2752 75 1024 -1 pproc(LNK1):PP
p 4592 2720 75 1024 -1 pproc(LNK2):PP
use eborderB 2592 1511 100 0 eborderB#0
xform 0 3872 2336
p 4368 1664 100 768 -1 author:$Author: mbec $
p 4592 1712 200 768 -1 file:$RCSfile: pssInterlock.sch,v $
[comments]
