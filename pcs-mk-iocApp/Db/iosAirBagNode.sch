[schematic2]
uniq 39
[tools]
[detail]
w 3912 4259 100 0 n#20 ecalcs.ecalcs#11.INPC 4128 4256 3744 4256 3744 3872 3552 3872 eaos.eaos#1.VAL
w 3272 3907 100 0 n#35 hwin.hwin#21.in 3296 3904 3296 3904 eaos.eaos#1.DOL
w 2648 4443 100 0 n#30 hwin.hwin#29.in 2656 4432 2688 4432 ecalcs.ecalcs#25.INPE
w 3112 4379 100 0 n#27 ecalcs.ecalcs#25.VAL 2976 4368 3296 4368 eais.eais#8.INP
w 2648 4571 100 0 n#26 hwin.hwin#6.in 2656 4560 2688 4560 ecalcs.ecalcs#25.INPA
w 4104 4235 100 0 n#19 hwin.hwin#17.in 4128 4224 4128 4224 ecalcs.ecalcs#11.INPD
w 4104 4299 100 0 n#16 hwin.hwin#15.in 4128 4288 4128 4288 ecalcs.ecalcs#11.INPB
w 3756 4355 100 0 sensor outhier.sensor.p 3840 4352 3744 4352 3744 4320 junction
w 3804 4323 100 0 sensor eais.eais#8.VAL 3552 4320 4128 4320 ecalcs.ecalcs#11.INPA
w 3534 3851 100 0 n#4 hwout.hwout#3.outp 3552 3840 3552 3840 eaos.eaos#1.OUT
s 3104 4480 100 0 This record is read .PP by the level above
s 4656 5136 80 1536 $Id: iosAirBagNode.sch,v 1.3 2001/09/07 22:08:58 mbec Exp $
s 4896 2944 100 0 iosAirBagNode.sch
s 4672 2880 100 0 RGO Cambridge
s 4672 2944 100 0 Andrew Johnson
s 4896 2880 100 0 APSS Air-bag Sector I/O
s 2224 4464 100 0 psi to N/cm^2 conversion factor
s 2464 4640 100 0 This converts sensor reading from psi to N/cm^2
s 2592 3264 100 0 Limits rate of output change in the positive direction
s 2592 3232 100 0 gives immediate response to change in the 
s 2592 3200 100 0 negitive direction.
s 2592 3168 100 0 i.e. slow ramp up but instant change down
[cell use]
use hwin 3936 4183 100 0 hwin#17
xform 0 4032 4224
p 4032 4208 100 1280 -1 val(in):$(top)apss:simFactor
use hwin 3936 4247 100 0 hwin#15
xform 0 4032 4288
p 4032 4272 100 1280 -1 val(in):$(top)apss:simFeedback
use hwin 2464 4519 100 0 hwin#6
xform 0 2560 4560
p 2560 4544 100 1280 -1 val(in):$(top)PNB$(box):SpareAi1 .MS
use hwin 3104 3863 100 0 hwin#21
xform 0 3200 3904
p 3200 3888 100 1280 -1 val(in):$(top)apss:demand
use hwin 2464 4391 100 0 hwin#29
xform 0 2560 4432
p 2560 4432 100 2048 -1 val(in):0.689
use ecalcs 4128 3847 100 0 ecalcs#11
xform 0 4272 4112
p 4128 3840 100 0 1 CALC:MAX(A*B+C*D*(1-B),0)
p 4240 4368 100 1024 -1 name:$(top)apss:simSensor$(box)
use ecalcs 2688 4087 100 0 ecalcs#25
xform 0 2832 4352
p 2752 4048 100 0 1 CALC:A*E
p 2481 4518 100 0 0 DESC:convert psi to N/cm^2
p 2400 4238 100 0 0 EGU:N/cm^2
p 2800 4080 100 1024 1 name:$(top)apss:convSensor$(box)
p 2688 4560 75 1280 -1 palrm(INPA):MS
use eais 3296 4263 100 0 eais#8
xform 0 3424 4336
p 3296 4256 100 0 1 DTYP:Soft Channel
p 3296 4224 100 0 1 EGU:N/cm^2
p 3456 4128 100 0 1 HHSV:MAJOR
p 3296 4160 100 0 1 HIGH:1.5
p 3296 4128 100 0 1 HIHI:1.6
p 3456 4192 100 0 1 HOPR:1.6
p 3456 4160 100 0 1 HSV:MINOR
p 3296 4192 100 0 1 LOPR:0.0
p 3456 4224 100 0 1 PREC:4
p 3296 4096 100 0 1 SIML:$(top)simFull
p 3296 4064 100 0 1 SIOL:$(top)apss:simSensor$(box)
p 3424 4400 100 1024 -1 name:$(top)apss:sensor$(box)
p 3296 4368 75 1280 -1 palrm(INP):MS
p 3264 4368 75 1280 -1 pproc(INP):PP
use outhier 3808 4384 100 0 sensor
xform 0 3824 4352
use bc200tr 2080 2664 -100 0 frame
xform 0 3760 3968
use hwout 3552 3799 100 0 hwout#3
xform 0 3648 3840
p 3648 3824 100 768 -1 val(outp):CAN#PNB$(box):PnuDemand
use eaos 3296 3783 100 0 eaos#1
xform 0 3424 3872
p 3076 4058 100 0 0 DESC:Air-bag sector pneumatic demand
p 3456 3680 100 0 1 DRVH:1.0
p 3296 3680 100 0 1 DRVL:0.0
p 3296 3776 100 0 1 DTYP:CANbus
p 3296 3584 100 0 1 EGU:N/cm^2
p 3456 3744 100 0 1 EGUF:1.24
p 3296 3744 100 0 1 EGUL:0.0
p 3456 3552 100 0 1 EVNT:$(apssEvent)
p 3456 3616 100 0 1 HHSV:MAJOR
p 3296 3648 100 0 1 HIGH:0.9
p 3296 3616 100 0 1 HIHI:1
p 3456 3712 100 0 1 HOPR:1
p 3456 3648 100 0 1 HSV:MINOR
p 3296 3424 100 0 1 LINR:LINEAR
p 3296 3712 100 0 1 LOPR:0.0
p 3296 3520 100 0 1 OMSL:closed_loop
p 3456 3584 100 0 1 PREC:4
p 3296 3552 100 0 1 SCAN:Event
p 3296 3456 100 0 1 SIML:$(top)simFull
p 3296 3488 100 0 1 SIOL:$(top)apss:simSensor$(box).PROC
p 3424 3952 100 1024 -1 name:$(top)PNB$(box):PnuDemand
[comments]
