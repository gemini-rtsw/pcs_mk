[schematic2]
uniq 50
[tools]
[detail]
w 2440 1042 100 0 c#49 inhier.Disable.P 2192 1040 2736 1040 egenSub.egenSub#18.SDIS
w 2528 1234 100 0 n#47 hwin.AxialDeadBand.in 2368 1232 2736 1232 egenSub.egenSub#18.INPI
w 2528 1362 100 0 n#44 hwin.X-DefDeadBand.in 2368 1360 2736 1360 egenSub.egenSub#18.INPG
w 2528 1298 100 0 n#43 hwin.LateralDeadBand.in 2368 1296 2736 1296 egenSub.egenSub#18.INPH
w 3200 1042 100 0 n#39 egenSub.egenSub#18.FLNK 3024 1040 3424 1040 outhier.FLNK.p
w 3200 1266 100 0 n#38 egenSub.egenSub#18.VALI 3024 1264 3424 1264 outhier.Vol9.p
w 3200 1330 100 0 n#37 egenSub.egenSub#18.VALH 3024 1328 3424 1328 outhier.Vol8.p
w 3200 1394 100 0 n#36 egenSub.egenSub#18.VALG 3024 1392 3424 1392 outhier.Vol7.p
w 3200 1458 100 0 n#35 egenSub.egenSub#18.VALF 3024 1456 3424 1456 outhier.Vol6.p
w 3200 1522 100 0 n#34 egenSub.egenSub#18.VALE 3024 1520 3424 1520 outhier.Vol5.p
w 3200 1586 100 0 n#33 egenSub.egenSub#18.VALD 3024 1584 3424 1584 outhier.Vol4.p
w 3200 1650 100 0 n#32 egenSub.egenSub#18.VALC 3024 1648 3424 1648 outhier.Vol3.p
w 3200 1714 100 0 n#31 egenSub.egenSub#18.VALB 3024 1712 3424 1712 outhier.Vol2.p
w 3200 1778 100 0 n#30 egenSub.egenSub#18.VALA 3024 1776 3424 1776 outhier.Vol1.p
w 2440 1074 100 0 n#25 inhier.SLNK.P 2192 1072 2736 1072 egenSub.egenSub#18.SLNK
w 2440 1426 100 0 n#24 inhier.Rz.P 2192 1424 2736 1424 egenSub.egenSub#18.INPF
w 2440 1490 100 0 n#23 inhier.Ry.P 2192 1488 2736 1488 egenSub.egenSub#18.INPE
w 2440 1554 100 0 n#22 inhier.Rx.P 2192 1552 2736 1552 egenSub.egenSub#18.INPD
w 2440 1618 100 0 n#21 inhier.Tz.P 2192 1616 2736 1616 egenSub.egenSub#18.INPC
w 2440 1682 100 0 n#20 inhier.Ty.P 2192 1680 2736 1680 egenSub.egenSub#18.INPB
w 2440 1746 100 0 n#19 inhier.Tx.P 2192 1744 2736 1744 egenSub.egenSub#18.INPA
s 3536 112 200 0 File : pssPosnToVol
n 3488 176 4384 480 100
converts a demanded position vector of 6 terms to a demanded volume
vector of 9 terms. Does not yet include 6 zone control. 
_
[cell use]
use inhier 2080 1024 100 0 Disable
xform 0 2192 1040
use hwin 2000 1216 100 0 AxialDeadBand
xform 0 2272 1232
p 2179 1224 100 0 -1 val(in):.01
use hwin 2000 1344 100 0 X-DefDeadBand
xform 0 2272 1360
p 2179 1352 100 0 -1 val(in):.01
use hwin 2000 1280 100 0 LateralDeadBand
xform 0 2272 1296
p 2179 1288 100 0 -1 val(in):.01
use outhier 3456 1776 100 0 Vol1
xform 0 3408 1776
use outhier 3456 1712 100 0 Vol2
xform 0 3408 1712
use outhier 3456 1648 100 0 Vol3
xform 0 3408 1648
use outhier 3456 1584 100 0 Vol4
xform 0 3408 1584
use outhier 3456 1520 100 0 Vol5
xform 0 3408 1520
use outhier 3456 1456 100 0 Vol6
xform 0 3408 1456
use outhier 3456 1392 100 0 Vol7
xform 0 3408 1392
use outhier 3456 1328 100 0 Vol8
xform 0 3408 1328
use outhier 3456 1264 100 0 Vol9
xform 0 3408 1264
use outhier 3456 1040 100 0 FLNK
xform 0 3408 1040
use egenSub 2760 984 100 0 egenSub#18
xform 0 2880 1408
p 2784 832 100 0 1 DISV:0
p 2784 942 100 0 1 INAM:pssPosnToVolInit
p 2784 864 100 0 1 PREC:3
p 2784 910 100 0 1 SNAM:pssPosnToVol
p 2768 974 100 0 1 name:$(top)pss:posnToVol
use inhier 2144 1744 100 0 Tx
xform 0 2192 1744
use inhier 2144 1680 100 0 Ty
xform 0 2192 1680
use inhier 2144 1616 100 0 Tz
xform 0 2192 1616
use inhier 2144 1552 100 0 Rx
xform 0 2192 1552
use inhier 2144 1488 100 0 Ry
xform 0 2192 1488
use inhier 2144 1424 100 0 Rz
xform 0 2192 1424
use inhier 2112 1072 100 0 SLNK
xform 0 2192 1072
use bc200 1168 -104 -100 0 frame
xform 0 2848 1200
[comments]
