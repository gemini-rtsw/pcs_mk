[schematic2]
uniq 399
[tools]
[detail]
w 2564 5275 100 0 n#398 eais.eais#94.FLNK 2208 5472 2560 5472 2560 5088 junction
w 2354 5099 100 0 n#398 eais.eais#99.FLNK 2208 5088 2560 5088 2560 5056 2688 5056 ecalcs.ecalcs#395.SLNK
w 2436 5227 100 0 n#397 ecalcs.ecalcs#395.INPB 2688 5408 2432 5408 2432 5056 2208 5056 eais.eais#99.VAL
w 2418 5451 100 0 n#396 eais.eais#94.VAL 2208 5440 2688 5440 ecalcs.ecalcs#395.INPA
w 2754 3763 100 0 n#392 hwin.hwin#393.in 2784 3760 2784 3760 eais.eais#394.INP
w 1954 3763 100 0 n#391 eais.eais#389.INP 1984 3760 1984 3760 hwin.hwin#390.in
w 1922 5107 100 0 n#106 hwin.hwin#105.in 1952 5104 1952 5104 eais.eais#99.INP
w 1922 4611 100 0 n#104 hwin.hwin#103.in 1952 4608 1952 4608 eais.eais#98.INP
w 1922 5499 100 0 n#102 hwin.hwin#101.in 1952 5488 1952 5488 eais.eais#94.INP
s 4272 3520 100 0 APSS parameter records
s 4272 3584 100 0 apssParams.sch
s 4048 3584 100 0 Andrew Johnson
s 4048 3520 100 0 RGO Cambridge
s 4032 5776 80 1536 $Id: apssParams.sch,v 1.3 2001/09/07 22:08:46 mbec Exp $
s 2464 4000 250 256 Air Bag Simulator Parameters
[cell use]
use ecalcs 2688 4967 100 0 ecalcs#395
xform 0 2832 5232
p 2752 4944 100 0 1 CALC:A*B
p 2816 5568 200 256 -1 DESC:Target Axial load
p 2752 4912 100 0 1 EGU:N
p 2752 4880 100 0 1 PREC:0
p 2816 5488 100 1024 -1 name:$(top)apss:loadSet
use eais 1952 5383 100 0 eais#94
xform 0 2080 5456
p 2080 5600 200 256 -1 DESC:Mirror Weight
p 2016 5376 100 0 1 EGU:N
p 2016 5344 100 0 1 PREC:0
p 2080 5520 100 1024 -1 name:$(top)apss:mirrorWeight
use eais 1952 4503 100 0 eais#98
xform 0 2080 4576
p 2048 4720 200 256 -1 DESC:Effective area of air-bag
p 2016 4496 100 0 1 EGU:cm^2
p 2016 4464 100 0 1 PREC:0
p 2080 4640 100 1024 -1 name:$(top)apss:bagArea
use eais 1952 4999 100 0 eais#99
xform 0 2080 5072
p 2048 5216 200 256 -1 DESC:Proportion of load on Axials
p 2016 4992 100 0 1 EGU:
p 2016 4960 100 0 1 PREC:2
p 2080 5136 100 1024 -1 name:$(top)apss:loadRatio
use eais 1984 3655 100 0 eais#389
xform 0 2112 3728
p 2080 3872 200 256 -1 DESC:Feedback Ratio
p 2048 3648 100 0 1 EGU:
p 2048 3584 100 0 1 HOPR:1.00
p 2048 3552 100 0 1 LOPR:0.00
p 2048 3616 100 0 1 PREC:2
p 2112 3792 100 1024 -1 name:$(top)apss:simFeedback
use eais 2784 3655 100 0 eais#394
xform 0 2912 3728
p 2880 3872 200 256 -1 DESC:Gain factor
p 2848 3648 100 0 1 EGU:
p 2848 3584 100 0 1 HOPR:2.00
p 2848 3552 100 0 1 LOPR:0.00
p 2848 3616 100 0 1 PREC:2
p 2912 3792 100 1024 -1 name:$(top)apss:simFactor
use hwin 1760 5447 100 0 hwin#101
xform 0 1856 5488
p 1856 5488 100 2048 -1 val(in):220000
use hwin 1760 4567 100 0 hwin#103
xform 0 1856 4608
p 1856 4608 100 2048 -1 val(in):489186
use hwin 1760 5063 100 0 hwin#105
xform 0 1856 5104
p 1856 5104 100 2048 -1 val(in):0.20
use hwin 1792 3719 100 0 hwin#390
xform 0 1888 3760
p 1888 3760 100 2048 -1 val(in):0.50
use hwin 2592 3719 100 0 hwin#393
xform 0 2688 3760
p 2688 3760 100 2048 -1 val(in):1.00
use bc200tr 1456 3304 -100 0 frame
xform 0 3136 4608
[comments]
