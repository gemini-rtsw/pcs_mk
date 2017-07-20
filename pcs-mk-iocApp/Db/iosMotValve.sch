[schematic2]
uniq 63
[tools]
[detail]
w 1160 434 100 0 n#59 hwin.hwin#60.in 1152 432 1216 432 embbis.embbis#61.INP
s 2176 -160 100 0 Motorised Valve status
s 2176 -96 100 0 File: iosMotValve
s 1952 -160 100 0 RGO Cambridge
s 1952 -96 100 0 John Maclean
[cell use]
use bb200tr 160 -376 -100 0 frame
xform 0 1440 448
use embbis 1240 328 100 0 embbis#61
xform 0 1344 400
p 1280 318 100 0 1 DTYP:CANbus
p 1280 224 100 0 1 SCAN:I/O Intr
p 1280 286 100 0 1 SIML:$(top)simFull .NPP .NMS
p 1280 254 100 0 1 SIOL:$(top)exec:modeSimValve
p 1200 478 100 0 1 name:$(top)$(type)$(box):motStat
p 1280 190 100 0 1 ZRST:Stopped
p 1280 158 100 0 1 ONST:done
p 1488 190 100 0 1 ZRVL:0
p 1488 158 100 0 1 ONVL:1
p 1488 126 100 0 1 TWVL:2
p 1280 126 100 0 1 TWST:moving
p 1488 94 100 0 1 THVL:3
p 1264 94 100 0 1 THST:failed
p 1280 62 100 0 1 NOBT:4
p 1600 94 100 0 1 THSV:MAJOR
use hwin 984 392 100 0 hwin#60
xform 0 1056 432
p 848 462 100 0 -1 val(in):CAN#$(type)$(box)AppStat_3
[comments]
