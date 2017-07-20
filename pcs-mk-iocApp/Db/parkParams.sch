[schematic2]
uniq 45
[tools]
[detail]
s 4208 640 100 0 are set by a pvload file.
s 4208 672 100 0 All initial values for these parameters
s 4208 544 100 0 Andrew Johnson
s 4208 480 100 0 RGO Cambridge
s 4432 544 100 0 parkParams.sch
s 4192 2736 80 1536 $Id: parkParams.sch,v 1.4 2004/11/11 21:53:10 gemvx Exp $
s 4432 480 150 0 PARK Parameter records
[cell use]
use eais 2816 2551 100 0 eais#0
xform 0 2944 2624
p 2880 2528 100 0 1 EGU:mm
p 2880 2496 100 0 1 PREC:2
p 2944 2688 100 1024 -1 name:$(top)park:xPosn:parked
use eais 2816 2295 100 0 eais#1
xform 0 2944 2368
p 2880 2272 100 0 1 EGU:mm
p 2880 2240 100 0 1 PREC:2
p 2944 2432 100 1024 -1 name:$(top)park:yPosn:parked
use eais 2816 1783 100 0 eais#2
xform 0 2944 1856
p 2880 1760 100 0 1 EGU:mrad
p 2880 1728 100 0 1 PREC:2
p 2944 1920 100 1024 -1 name:$(top)park:xRotn:parked
use eais 2816 1527 100 0 eais#3
xform 0 2944 1600
p 2880 1504 100 0 1 EGU:mrad
p 2880 1472 100 0 1 PREC:2
p 2944 1664 100 1024 -1 name:$(top)park:yRotn:parked
use eais 2816 1271 100 0 eais#4
xform 0 2944 1344
p 2880 1248 100 0 1 EGU:mrad
p 2880 1216 100 0 1 PREC:2
p 2944 1408 100 1024 -1 name:$(top)park:zRotn:parked
use eais 2816 2039 100 0 eais#5
xform 0 2944 2112
p 2880 2016 100 0 1 EGU:mm
p 2880 1984 100 0 1 PREC:2
p 2944 2176 100 1024 -1 name:$(top)park:zPosn:down
use eais 3328 2039 100 0 eais#6
xform 0 3456 2112
p 3392 2016 100 0 1 EGU:mm
p 3392 1984 100 0 1 PREC:2
p 3456 2176 100 1024 -1 name:$(top)park:zPosn:up
use eais 3328 1783 100 0 eais#7
xform 0 3456 1856
p 3392 1760 100 0 1 EGU:mrad
p 3392 1728 100 0 1 PREC:2
p 3456 1920 100 1024 -1 name:$(top)park:xRotn:tol
use eais 3328 1527 100 0 eais#8
xform 0 3456 1600
p 3392 1504 100 0 1 EGU:mrad
p 3392 1472 100 0 1 PREC:2
p 3456 1664 100 1024 -1 name:$(top)park:yRotn:tol
use eais 3328 2551 100 0 eais#9
xform 0 3456 2624
p 3392 2528 100 0 1 EGU:mm
p 3392 2496 100 0 1 PREC:2
p 3456 2688 100 1024 -1 name:$(top)park:xPosn:tol
use eais 3328 2295 100 0 eais#10
xform 0 3456 2368
p 3392 2272 100 0 1 EGU:mm
p 3392 2240 100 0 1 PREC:2
p 3456 2432 100 1024 -1 name:$(top)park:yPosn:tol
use eais 3328 1271 100 0 eais#12
xform 0 3456 1344
p 3392 1248 100 0 1 EGU:mrad
p 3392 1216 100 0 1 PREC:2
p 3456 1408 100 1024 -1 name:$(top)park:zRotn:tol
use eais 3840 2039 100 0 eais#13
xform 0 3968 2112
p 3904 2016 100 0 1 EGU:mm
p 3904 1984 100 0 1 PREC:2
p 3968 2176 100 1024 -1 name:$(top)park:zPosn:min
use eais 3840 2295 100 0 eais#14
xform 0 3968 2368
p 3904 2272 100 0 1 EGU:mm
p 3904 2240 100 0 1 PREC:2
p 3968 2432 100 1024 -1 name:$(top)park:yPosn:min
use eais 3840 2551 100 0 eais#15
xform 0 3968 2624
p 3904 2528 100 0 1 EGU:mm
p 3904 2496 100 0 1 PREC:2
p 3968 2688 100 1024 -1 name:$(top)park:xPosn:min
use eais 3840 1783 100 0 eais#16
xform 0 3968 1856
p 3904 1760 100 0 1 EGU:mm
p 3904 1728 100 0 1 PREC:2
p 3968 1920 100 1024 -1 name:$(top)park:xPosn:max
use eais 3840 1527 100 0 eais#17
xform 0 3968 1600
p 3904 1504 100 0 1 EGU:mm
p 3904 1472 100 0 1 PREC:2
p 3968 1664 100 1024 -1 name:$(top)park:yPosn:max
use eais 3840 1271 100 0 eais#18
xform 0 3968 1344
p 3904 1248 100 0 1 EGU:mm
p 3904 1216 100 0 1 PREC:2
p 3968 1408 100 1024 -1 name:$(top)park:zPosn:max
use eais 1856 2551 100 0 eais#19
xform 0 1984 2624
p 1920 2528 100 0 1 EGU:seconds
p 1920 2496 100 0 1 PREC:0
p 1984 2688 100 1024 -1 name:$(top)park:realign:time
use eais 1856 2295 100 0 eais#20
xform 0 1984 2368
p 1920 2272 100 0 1 EGU:seconds
p 1920 2240 100 0 1 PREC:0
p 1984 2432 100 1024 -1 name:$(top)park:raise:time
use eais 1856 2039 100 0 eais#21
xform 0 1984 2112
p 1920 2016 100 0 1 EGU:seconds
p 1920 1984 100 0 1 PREC:0
p 1984 2176 100 1024 -1 name:$(top)park:postPark:time
use eais 1856 1783 100 0 eais#22
xform 0 1984 1856
p 1920 1760 100 0 1 EGU:seconds
p 1920 1728 100 0 1 PREC:0
p 1984 1920 100 1024 -1 name:$(top)park:inflate:time
use eais 1856 1527 100 0 eais#23
xform 0 1984 1600
p 1920 1504 100 0 1 EGU:seconds
p 1920 1472 100 0 1 PREC:0
p 1984 1664 100 1024 -1 name:$(top)park:pressurise:time
use eais 1856 759 100 0 eais#24
xform 0 1984 832
p 1920 736 100 0 1 EGU:seconds
p 1920 704 100 0 1 PREC:0
p 1984 896 100 1024 -1 name:$(top)park:depressurise:time
use eais 1856 1015 100 0 eais#25
xform 0 1984 1088
p 1920 992 100 0 1 EGU:seconds
p 1920 960 100 0 1 PREC:0
p 1984 1152 100 1024 -1 name:$(top)park:lower:time
use eais 1856 1271 100 0 eais#26
xform 0 1984 1344
p 1920 1248 100 0 1 EGU:seconds
p 1920 1216 100 0 1 PREC:0
p 1984 1408 100 1024 -1 name:$(top)park:prePark:time
use eais 1856 503 100 0 eais#28
xform 0 1984 576
p 1920 480 100 0 1 EGU:seconds
p 1920 448 100 0 1 PREC:0
p 1984 640 100 1024 -1 name:$(top)park:deflate:time
use eais 2336 2295 100 0 eais#30
xform 0 2464 2368
p 2400 2272 100 0 1 EGU:seconds
p 2400 2240 100 0 1 PREC:0
p 2464 2432 100 1024 -1 name:$(top)park:apssStart:time
use eais 2336 2551 100 0 eais#31
xform 0 2464 2624
p 2400 2528 100 0 1 EGU:seconds
p 2400 2496 100 0 1 PREC:0
p 2464 2688 100 1024 -1 name:$(top)park:pssStart:time
use eais 2336 1783 100 0 eais#33
xform 0 2464 1856
p 2400 1760 100 0 1 EGU:N
p 2400 1728 100 0 1 PREC:0
p 2464 1920 100 1024 -1 name:$(top)park:m1weight:tol
use eais 2336 1527 100 0 eais#34
xform 0 2464 1600
p 2400 1504 100 0 1 EGU:N
p 2400 1472 100 0 1 PREC:0
p 2464 1664 100 1024 -1 name:$(top)park:axLoad:up
use eais 2336 1271 100 0 eais#35
xform 0 2464 1344
p 2400 1248 100 0 1 EGU:N
p 2400 1216 100 0 1 PREC:0
p 2464 1408 100 1024 -1 name:$(top)park:axLoad:down
use eais 2336 759 100 0 eais#36
xform 0 2464 832
p 2400 736 100 0 1 EGU:mm
p 2400 704 100 0 1 PREC:2
p 2464 896 100 1024 -1 name:$(top)park:posnDiag2:max
use eais 2336 1015 100 0 eais#37
xform 0 2464 1088
p 2400 992 100 0 1 EGU:mm
p 2400 960 100 0 1 PREC:2
p 2464 1152 100 1024 -1 name:$(top)park:posnDiag1:max
use eais 2816 1015 100 0 eais#42
xform 0 2944 1088
p 2880 992 100 0 1 EGU:N/cm^2
p 2880 960 100 0 1 PREC:2
p 2944 1152 100 1024 -1 name:$(top)park:apssManDmd
use ebis 2336 2039 100 0 ebis#38
xform 0 2464 2112
p 2400 2000 100 0 1 ONAM:YES
p 2400 2032 100 0 1 ZNAM:NO
p 2464 2176 100 1024 -1 name:$(top)park:useAos
use bc200tr 1616 264 -100 0 frame
xform 0 3296 1568
[comments]
