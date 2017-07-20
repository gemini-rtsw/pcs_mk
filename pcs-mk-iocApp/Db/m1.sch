[schematic2]
uniq 12
[tools]
[detail]
s 2432 3472 80 1536 $Id: m1.sch,v 1.3 2001/09/07 22:09:07 mbec Exp $
s 2432 1232 100 0 RGO, Cambridge
s 2432 1280 100 0 Andrew Johnson
s 2688 1216 150 0 Gemini PCS Subsystems
s 160 1600 200 0 Records for Test purposes
s 2656 1280 100 0 m1.sch
[cell use]
use eaos 544 1351 100 0 eaos#11
xform 0 672 1440
p 324 1626 100 0 0 DESC:Temporary Temperature
p 288 1198 100 0 0 DRVH:30
p 288 1166 100 0 0 DRVL:-20
p 672 1328 100 0 1 EGU:Celcius
p 672 1296 100 0 1 EGUF:30
p 544 1296 100 0 1 EGUL:-20
p 672 1264 100 0 1 HOPR:30
p 544 1264 100 0 1 LOPR:-20
p 544 1328 100 0 1 PREC:1
p 560 1520 100 0 -1 name:$(top)temperature
use ios 2624 2151 100 0 ios#9
xform 0 2768 2448
use aos 2144 2151 100 0 aos#8
xform 0 2288 2448
use pss 1664 2151 100 0 pss#7
xform 0 1808 2448
use apss 1184 2151 100 0 apss#6
xform 0 1328 2448
use css 704 2151 100 0 css#5
xform 0 848 2448
use tms 224 2151 100 0 tms#4
xform 0 368 2448
use cmd 224 2919 100 0 cmd#3
xform 0 1568 3104
use bc200tr -144 1000 -100 0 frame
xform 0 1536 2304
[comments]
