[schematic2]
uniq 4
[tools]
[detail]
s 4144 3472 80 1536 $Id: cmdTcsInterface.sch,v 1.4 2002/08/07 19:40:20 gemvx Exp $
s 4384 1280 100 0 cmdTcsInterface.sch
s 4160 1280 100 0 Andrew Johnson
s 4160 1216 100 0 RGO Cambridge
s 2432 2304 100 0 This record may eventually move to
s 2432 2272 100 0 become the DHS logrecord for the
s 2432 2240 100 0 whole M1 control system.
[cell use]
use esirs 2048 2919 100 0 esirs#3
xform 0 2256 3072
p 2304 2864 100 0 1 HHSV:MAJOR
p 2112 2912 100 0 1 HIGH:100
p 2112 2864 100 0 1 HIHI:200
p 2304 2896 100 0 1 HSV:MINOR
p 2208 3216 100 1024 -1 name:$(top)TIME:health
use estringouts 2048 2215 100 0 estringouts#2
xform 0 2176 2288
p 1984 2254 100 0 0 VAL:Time System Interface logrecord
p 2176 2352 100 1024 -1 name:$(top)logrecord
use ebos 2048 2631 100 0 ebos#1
xform 0 2176 2720
p 2112 2560 100 0 1 ONAM:Simulating
p 2112 2528 100 0 1 OSV:MINOR
p 2112 2624 100 0 1 ZNAM:Normal
p 2112 2592 100 0 1 ZSV:NO_ALARM
p 2176 2800 100 1024 -1 name:$(top)TIME:intSimulate
use bc200tr 1568 1000 -100 0 frame
xform 0 3248 2304
[comments]
