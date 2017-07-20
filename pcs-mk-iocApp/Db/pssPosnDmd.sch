[schematic2]
uniq 27
[tools]
[detail]
w 6360 4491 100 0 volDmd egenSub.egenSub#1.VALA 6272 4480 6496 4480 outhier.posnDmd.p
w 6360 3755 100 0 c#24 egenSub.egenSub#1.FLNK 6272 3744 6496 3744 outhier.FLNK.p
w 5880 4139 100 0 n#17 inhier.Rz.P 5824 4128 5984 4128 egenSub.egenSub#1.INPF
w 5880 4203 100 0 n#16 inhier.Ry.P 5824 4192 5984 4192 egenSub.egenSub#1.INPE
w 5880 4267 100 0 n#15 inhier.Rx.P 5824 4256 5984 4256 egenSub.egenSub#1.INPD
w 5880 4331 100 0 n#14 inhier.Tz.P 5824 4320 5984 4320 egenSub.egenSub#1.INPC
w 5880 4395 100 0 n#13 inhier.Ty.P 5824 4384 5984 4384 egenSub.egenSub#1.INPB
w 5880 4459 100 0 Vol1 inhier.Tx.P 5824 4448 5984 4448 egenSub.egenSub#1.INPA
[cell use]
use outhier 6528 3728 100 0 FLNK
xform 0 6480 3744
use outhier 6528 4464 100 0 posnDmd
xform 0 6480 4480
use inhier 5760 4112 100 0 Rz
xform 0 5824 4128
use inhier 5760 4176 100 0 Ry
xform 0 5824 4192
use inhier 5760 4240 100 0 Rx
xform 0 5824 4256
use inhier 5760 4304 100 0 Tz
xform 0 5824 4320
use inhier 5760 4368 100 0 Ty
xform 0 5824 4384
use inhier 5760 4432 100 0 Tx
xform 0 5824 4448
use egenSub 5984 3687 100 0 egenSub#1
xform 0 6128 4112
p 5827 4427 100 0 0 DESC:supplies one position set
p 5761 3205 100 0 0 FTVJ:DOUBLE
p 5984 3648 100 0 1 INAM:pssPosnSet
p 5984 3552 100 0 1 NOVA:6
p 5984 3520 100 0 1 PREC:3
p 5984 3600 100 0 1 SNAM:pssPosnSet
p 6096 3680 100 1024 1 name:$(top)pss:posnSet$(positionSet)
use eborderB 4960 3127 100 0 eborderB#0
xform 0 6240 3952
p 6736 3280 100 768 -1 author:$Author: mbec $
p 6720 3248 100 768 -1 date:$Date: 2001/09/07 22:09:14 $
p 6960 3328 200 768 -1 file:$RCSfile: pssPosnDmd.sch,v $
[comments]
