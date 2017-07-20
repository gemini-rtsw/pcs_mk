[schematic2]
uniq 23
[tools]
[detail]
w 4168 2731 100 0 n#20 hwout.hwout#19.outp 4192 2720 4192 2720 eseqs.eseqs#12.LNK1
w 3848 2723 100 0 n#16 hwin.hwin#15.in 3872 2720 3872 2720 eseqs.eseqs#12.DOL1
w 3428 2611 100 0 n#14 elongouts.elongouts#1.FLNK 3296 2800 3424 2800 3424 2432 junction
w 3428 2235 100 0 n#14 elongouts.elongouts#9.FLNK 3296 2080 3424 2080 3424 2400 junction
w 3624 2411 100 0 n#14 elongouts.elongouts#4.FLNK 3296 2432 3424 2432 3424 2400 3872 2400 eseqs.eseqs#12.SLNK
w 3006 2091 100 0 n#7 hwin.hwin#8.in 3008 2080 3040 2080 elongouts.elongouts#9.DOL
w 3006 2443 100 0 n#6 hwin.hwin#5.in 3008 2432 3040 2432 elongouts.elongouts#4.DOL
w 3006 2811 100 0 n#3 hwin.hwin#2.in 3008 2800 3040 2800 elongouts.elongouts#1.DOL
s 4288 2768 100 0 Remove heater drive from rad pannels
[cell use]
use hwout 4192 2679 100 0 hwout#19
xform 0 4288 2720
p 4288 2720 100 1536 -1 val(outp):$(top)tms:radHeatDmd.VAL .PP .NMS
use hwin 3680 2679 100 0 hwin#15
xform 0 3776 2720
p 3776 2720 100 2048 -1 val(in):0
use hwin 2816 2039 100 0 hwin#8
xform 0 2912 2080
p 2912 2080 100 2048 -1 val(in):0
use hwin 2816 2391 100 0 hwin#5
xform 0 2912 2432
p 2912 2432 100 2048 -1 val(in):0
use hwin 2816 2759 100 0 hwin#2
xform 0 2912 2800
p 2912 2800 100 2048 -1 val(in):0
use eseqs 3872 2311 100 0 eseqs#12
xform 0 4032 2560
p 3518 2857 100 0 0 DESC:Propagate tms interlock
p 3984 2304 100 1024 -1 name:$(top)tms:interlockSeq
p 4208 2720 75 1024 -1 pproc(LNK1):PP
p 4208 2688 75 1024 -1 pproc(LNK2):PP
use elongouts 3040 1959 100 0 elongouts#9
xform 0 3168 2048
p 2925 2393 100 0 0 DESC:Detects thermal ilk
p 3104 1904 100 0 1 EVNT:$(thermalEvent)
p 3104 1872 100 0 1 OMSL:closed_loop
p 3104 1936 100 0 1 SCAN:Event
p 3184 2144 100 1024 -1 name:$(top)tms:thermalIlock
p 3296 2016 75 768 -1 pproc(OUT):PP
use elongouts 3040 2311 100 0 elongouts#4
xform 0 3168 2400
p 2925 2745 100 0 0 DESC:Detects quake Ilk
p 3104 2256 100 0 1 EVNT:$(quakeEvent)
p 3104 2224 100 0 1 OMSL:closed_loop
p 3104 2288 100 0 1 SCAN:Event
p 3184 2496 100 1024 -1 name:$(top)tms:quakelock
p 3296 2368 75 768 -1 pproc(OUT):PP
use elongouts 3040 2679 100 0 elongouts#1
xform 0 3168 2768
p 2925 3113 100 0 0 DESC:Detects estop
p 3104 2624 100 0 1 EVNT:$(estopEvent)
p 3104 2592 100 0 1 OMSL:closed_loop
p 3104 2656 100 0 1 SCAN:Event
p 3184 2864 100 1024 -1 name:$(top)tms:eStopIlock
p 3296 2736 75 768 -1 pproc(OUT):PP
use eborderB 2592 1511 100 0 eborderB#0
xform 0 3872 2336
p 4368 1664 100 768 -1 author:$Author: mbec $
p 4592 1712 200 768 -1 file:$RCSfile: tmsInterlock.sch,v $
[comments]
