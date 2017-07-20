[schematic2]
uniq 15
[tools]
[detail]
w 302 811 100 0 n#13 hwin.hwin#14.in 288 800 352 800 ecalcs.ecalcs#2.INPJ
w 302 843 100 0 n#12 hwin.hwin#11.in 288 832 352 832 ecalcs.ecalcs#2.INPI
w 744 907 100 0 VAL ecalcs.ecalcs#2.VAL 640 896 896 896 outhier.VAL.p
w 302 907 100 0 n#9 hwin.hwin#5.in 288 896 352 896 ecalcs.ecalcs#2.INPG
w 302 971 100 0 n#8 hwin.hwin#4.in 288 960 352 960 ecalcs.ecalcs#2.INPE
w 302 1035 100 0 n#7 hwin.hwin#3.in 288 1024 352 1024 ecalcs.ecalcs#2.INPC
w 214 1091 100 0 INP inhier.INP.P 112 1088 352 1088 ecalcs.ecalcs#2.INPA
s 640 544 100 0 Alarm values set by pvLoad
s -576 960 100 0 INPE = Scaling factor based on LVDT power supply
s -224 896 100 0 INPG = Offset in mm
s -320 1088 100 0 INPA = LVDT output voltage
s -448 1280 100 0 LVDT sesnitivity, scaling factor and
s -448 1232 100 0 offset set by pvLoad for each sensor
s -400 1024 100 0 INPC = LVDT sensitivity in V/mm/V
[cell use]
use hwin 96 983 100 0 hwin#3
xform 0 192 1024
p 192 1024 100 2048 -1 val(in):.560
use hwin 96 919 100 0 hwin#4
xform 0 192 960
p 192 960 100 2048 -1 val(in):1
use hwin 96 855 100 0 hwin#5
xform 0 192 896
p 192 896 100 2048 -1 val(in):0
use hwin 96 791 100 0 hwin#11
xform 0 192 832
p 96 832 100 2048 -1 val(in):$(top)pssSimulate.$(simInp) .NPP .NMS
use hwin 96 759 100 0 hwin#14
xform 0 192 800
p -192 800 100 2048 -1 val(in):$(top)simFull
use outhier 864 855 100 0 VAL
xform 0 880 896
use inhier 48 1072 100 0 INP
xform 0 112 1088
use ecalcs 352 615 100 0 ecalcs#2
xform 0 496 880
p 416 384 100 0 1 CALC:J=0?-1*((A*E*C)+G):I
p 416 576 100 0 1 EGU:mm
p 416 448 100 0 1 HHSV:MAJOR
p 416 480 100 0 1 HSV:MINOR
p 416 544 100 0 1 LLSV:MAJOR
p 416 512 100 0 1 LSV:MINOR
p 416 416 100 0 1 PREC:3
p 464 608 100 1024 1 name:$(top)pss:posn$(sensor)
use eborderB -768 -105 100 0 eborderB#1
xform 0 512 720
p 720 32 100 768 -1 author:$Author: mbec $
p 992 16 100 768 -1 date:$Date: 2001/09/07 22:09:10 $
p 1232 96 120 768 -1 file:$RCSfile: pssConvPosnSensor.sch,v $
p 720 80 100 0 -1 revision:$Revision: 1.3 $
[comments]
