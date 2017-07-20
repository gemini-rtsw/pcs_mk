[schematic2]
uniq 35
[tools]
[detail]
w 6704 4098 100 0 n#30 pssMcb.pssMcb#0.OIF 7088 4096 6368 4096 6368 3456 junction
w 6504 3458 100 0 n#30 inhier.OIF.P 5968 3456 7088 3456 pssMcb.pssMcb#1.OIF
w 6788 3131 100 0 n#30 junction 6784 3456 6784 2816 7104 2816 pssMcb.pssMcb#31.OIF
w 6448 3275 100 0 Lateral_2 inhier.Lateral_2.P 5968 3264 6976 3264 6976 2976 7104 2976 pssMcb.pssMcb#31.M2DmdIn
w 6840 2731 100 0 n#33 efanouts.efanouts#19.LNK3 6400 3040 6624 3040 6624 2720 7104 2720 pssMcb.pssMcb#31.M2Slink
w 7696 2539 100 0 FLNK pssMcb.pssMcb#31.M2Flink 7104 2688 7040 2688 7040 2528 8400 2528 outhier.FLNK.p
w 8056 2722 100 0 n#29 pssMcb.pssMcb#31.M2posn 7744 2720 8416 2720 outhier.lat2Posn.p
w 8040 3426 100 0 n#28 pssMcb.pssMcb#1.M1posn 7728 3424 8400 3424 outhier.lat1Posn.p
w 8040 4066 100 0 n#27 pssMcb.pssMcb#0.M1posn 7728 4064 8400 4064 outhier.xDefPosn.p
w 6024 3026 100 0 n#23 inhier.SLNK.P 5936 3024 6160 3024 efanouts.efanouts#19.SLNK
w 6832 3426 100 0 n#21 efanouts.efanouts#19.LNK2 6400 3072 6624 3072 6624 3424 7088 3424 pssMcb.pssMcb#1.M1Slink
w 6530 3608 100 0 n#20 efanouts.efanouts#19.LNK1 6400 3104 6528 3104 6528 4064 7088 4064 pssMcb.pssMcb#0.M1Slink
w 6504 3682 100 0 n#17 inhier.Lateral_1.P 5968 3680 7088 3680 pssMcb.pssMcb#1.M1DmdIn
w 8040 4322 100 0 n#16 pssMcb.pssMcb#0.M1moving 7728 4320 8400 4320 outhier.xDefMoving.p
w 8056 2978 100 0 n#15 pssMcb.pssMcb#31.M2moving 7744 2976 8416 2976 outhier.lat2Moving.p
w 8040 3682 100 0 n#14 pssMcb.pssMcb#1.M1moving 7728 3680 8400 3680 outhier.lat1Moving.p
w 6510 4322 100 0 n#6 inhier.X-Definer.P 5968 4320 7088 4320 pssMcb.pssMcb#0.M1DmdIn
s 8176 2352 200 0 File : pssLateralMCs
n 6048 2368 6480 2496 100
Use fanout to initiate processing
of master cylinder motors in case
one of the motor records is
disabled during a move 
_
[cell use]
use pssMcb 7112 3240 100 0 pssMcb#1
xform 0 7408 3520
p 7168 3294 100 0 1 set:box 036
use pssMcb 7112 3880 100 0 pssMcb#0
xform 0 7408 4160
p 7168 3934 100 0 1 set:box 001
use pssMcb 7128 2600 100 0 pssMcb#31
xform 0 7424 2880
p 7184 2654 100 0 1 set:box 035
use inhier 5888 3456 100 0 OIF
xform 0 5968 3456
use inhier 5792 3024 100 0 SLNK
xform 0 5936 3024
use inhier 5824 3264 100 0 Lateral_2
xform 0 5968 3264
use inhier 5824 3680 100 0 Lateral_1
xform 0 5968 3680
use inhier 5824 4320 100 0 X-Definer
xform 0 5968 4320
use outhier 8432 4064 100 0 xDefPosn
xform 0 8384 4064
use outhier 8448 2720 100 0 lat2Posn
xform 0 8400 2720
use outhier 8432 3424 100 0 lat1Posn
xform 0 8384 3424
use outhier 8432 4320 100 0 xDefMoving
xform 0 8384 4320
use outhier 8448 2976 100 0 lat2Moving
xform 0 8400 2976
use outhier 8432 3680 100 0 lat1Moving
xform 0 8384 3680
use outhier 8432 2528 100 0 FLNK
xform 0 8384 2528
use efanouts 6184 2888 100 0 efanouts#19
xform 0 6280 3040
p 6160 2862 100 0 1 name:$(top)pss:latMCfanout
use bc200 5504 2152 -100 0 frame
xform 0 7184 3456
[comments]
