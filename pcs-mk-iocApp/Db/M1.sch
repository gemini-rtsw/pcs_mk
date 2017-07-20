[schematic2]
uniq 1
[tools]
[detail]
s 2368 3376 80 0 $Id: M1.sch,v 1.6 2001/09/07 22:08:44 mbec Exp $
s 2624 1120 150 0 Gemini PCS
s 2384 1184 100 0 Andrew Johnson
s 2384 1136 100 0 RGO, Cambridge
s 2592 1184 100 0 M1.sch
n 2076 1979 2274 2051 100
Shouldn't need this, 
but a bug in TDCT
makes it necessary
_
[cell use]
use bc200tr -208 904 -100 0 frame
xform 0 1472 2208
use m1 1152 2071 100 0 m1#0
xform 0 1344 2256
p 1568 2368 100 0 -1 setb:car_idle 0
p 1568 2336 100 0 -1 setc:car_paused 1
p 1568 2304 100 0 -1 setd:car_busy 2
p 1568 2272 100 0 -1 sete:car_error 3
p 1568 2240 100 0 -1 setf:NO_ALARM 0
p 1568 2208 100 0 -1 setg:MINOR_ALARM 1
p 1568 2176 100 0 -1 seth:MAJOR_ALARM 2
p 1568 2144 100 0 -1 seti:INVALID_ALARM 3
p 1792 2400 100 0 -1 setj:aosEvent 10
p 1792 2368 100 0 -1 setk:apssEvent 11
p 2016 2400 100 0 -1 setl:delta 0
p 2016 2368 100 0 -1 setm:absolute 1
p 1792 2304 100 0 -1 setn:quakeEvent 20
p 1792 2272 100 0 -1 seto:toppleEvent 21
p 1792 2240 100 0 -1 setp:serviceEvent 22
p 1792 2208 100 0 -1 setq:surfHeatEvent 23
p 1792 2176 100 0 -1 setr:thermalEvent 24
p 1792 2144 100 0 -1 sets:estopEvent 25
p 2016 2288 100 0 -1 sett:overTravelEvent 26
p 2016 2256 100 0 -1 setu:LCoverloadEvent 27
p 2103 1946 100 0 1 set0:top $(top)
[comments]
