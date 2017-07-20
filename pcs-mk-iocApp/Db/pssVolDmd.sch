[schematic2]
uniq 27
[tools]
[detail]
w 6360 4491 100 0 volDmd egenSub.egenSub#1.VALA 6272 4480 6496 4480 outhier.volDmd.p
w 6360 3755 100 0 c#24 egenSub.egenSub#1.FLNK 6272 3744 6496 3744 outhier.FLNK.p
w 5880 3947 100 0 n#23 inhier.Vol9.P 5824 3936 5984 3936 egenSub.egenSub#1.INPI
w 5880 3787 100 0 n#22 inhier.SLNK.P 5824 3776 5984 3776 egenSub.egenSub#1.SLNK
w 5880 3883 100 0 n#21 inhier.abs/delta.P 5824 3872 5984 3872 egenSub.egenSub#1.INPJ
w 5880 4011 100 0 n#19 inhier.Vol8.P 5824 4000 5984 4000 egenSub.egenSub#1.INPH
w 5880 4075 100 0 n#18 inhier.Vol7.P 5824 4064 5984 4064 egenSub.egenSub#1.INPG
w 5880 4139 100 0 n#17 inhier.Vol6.P 5824 4128 5984 4128 egenSub.egenSub#1.INPF
w 5880 4203 100 0 n#16 inhier.Vol5.P 5824 4192 5984 4192 egenSub.egenSub#1.INPE
w 5880 4267 100 0 n#15 inhier.Vol4.P 5824 4256 5984 4256 egenSub.egenSub#1.INPD
w 5880 4331 100 0 n#14 inhier.Vol3.P 5824 4320 5984 4320 egenSub.egenSub#1.INPC
w 5880 4395 100 0 n#13 inhier.Vol2.P 5824 4384 5984 4384 egenSub.egenSub#1.INPB
w 5880 4459 100 0 Vol1 inhier.Vol1.P 5824 4448 5984 4448 egenSub.egenSub#1.INPA
[cell use]
use outhier 6528 3728 100 0 FLNK
xform 0 6480 3744
use outhier 6528 4464 100 0 volDmd
xform 0 6480 4480
use inhier 5760 3760 100 0 SLNK
xform 0 5824 3776
use inhier 5696 3856 100 0 abs/delta
xform 0 5824 3872
use inhier 5760 3920 100 0 Vol9
xform 0 5824 3936
use inhier 5760 3984 100 0 Vol8
xform 0 5824 4000
use inhier 5760 4048 100 0 Vol7
xform 0 5824 4064
use inhier 5760 4112 100 0 Vol6
xform 0 5824 4128
use inhier 5760 4176 100 0 Vol5
xform 0 5824 4192
use inhier 5760 4240 100 0 Vol4
xform 0 5824 4256
use inhier 5760 4304 100 0 Vol3
xform 0 5824 4320
use inhier 5760 4368 100 0 Vol2
xform 0 5824 4384
use inhier 5760 4432 100 0 Vol1
xform 0 5824 4448
use egenSub 5984 3687 100 0 egenSub#1
xform 0 6128 4112
p 5827 4427 100 0 0 DESC:supplies one volume set
p 5761 3205 100 0 0 FTVJ:DOUBLE
p 5984 3648 100 0 1 INAM:pssVolumeSet
p 5984 3552 100 0 1 NOVA:10
p 5984 3520 100 0 1 PREC:3
p 5984 3600 100 0 1 SNAM:pssVolumeSet
p 6096 3680 100 1024 1 name:$(top)pss:volSet$(volumeSet)
use eborderB 4960 3127 100 0 eborderB#0
xform 0 6240 3952
[comments]
