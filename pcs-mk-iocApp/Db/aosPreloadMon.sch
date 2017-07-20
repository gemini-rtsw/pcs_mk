[schematic2]
uniq 29
[tools]
[detail]
w 5956 4555 100 2 n#28 hwin.hwin#27.in 5952 4560 5952 4560 ecalcs.ecalcs#24.INPA
w 5872 4379 100 0 n#26 ebis.ebis#0.VAL 5824 4368 5952 4368 ecalcs.ecalcs#24.INPG
w 5880 4187 100 0 n#25 ebis.ebis#0.FLNK 5824 4400 5856 4400 5856 4176 5952 4176 ecalcs.ecalcs#24.SLNK
w 5480 4427 100 0 n#23 ecalcs.ecalcs#11.VAL 5408 4352 5440 4352 5440 4416 5568 4416 ebis.ebis#0.INP
w 5464 4395 100 0 n#22 ecalcs.ecalcs#11.FLNK 5408 4384 5568 4384 ebis.ebis#0.SLNK
w 4680 3947 100 0 n#10 junction 4416 4224 4416 3936 4992 3936 4992 4224 5120 4224 ecalcs.ecalcs#11.INPK
w 4392 4235 100 0 n#10 eais.eais#1.VAL 4320 4224 4512 4224 ecalcs.ecalcs#2.INPK
w 4936 4363 100 0 n#21 ecalcs.ecalcs#2.VAL 4800 4352 5120 4352 ecalcs.ecalcs#11.INPG
w 5124 4475 100 2 n#20 hwin.hwin#19.in 5120 4480 5120 4480 ecalcs.ecalcs#11.INPC
w 5124 4507 100 2 n#16 ecalcs.ecalcs#11.INPB 5120 4512 5120 4512 hwin.hwin#15.in
w 5124 4539 100 2 n#14 ecalcs.ecalcs#11.INPA 5120 4544 5120 4544 hwin.hwin#13.in
w 4984 4171 100 0 n#12 ecalcs.ecalcs#2.FLNK 4800 4384 4896 4384 4896 4160 5120 4160 ecalcs.ecalcs#11.SLNK
w 4516 4475 100 2 n#8 hwin.hwin#7.in 4512 4480 4512 4480 ecalcs.ecalcs#2.INPC
w 4516 4507 100 2 n#6 hwin.hwin#5.in 4512 4512 4512 4512 ecalcs.ecalcs#2.INPB
w 4516 4539 100 2 n#4 hwin.hwin#3.in 4512 4544 4512 4544 ecalcs.ecalcs#2.INPA
s 5856 3728 100 0 Monitor Preload
s 5648 3664 100 0 J. Maclean
[cell use]
use hwin 4928 4439 100 0 hwin#19
xform 0 5024 4480
p 5024 4480 100 2048 -1 val(in):$(top)PNB030:JocPressure
use hwin 4928 4471 100 0 hwin#15
xform 0 5024 4512
p 5024 4512 100 2048 -1 val(in):$(top)PNB025:JocPressure
use hwin 4928 4503 100 0 hwin#13
xform 0 5024 4544
p 5024 4544 100 2048 -1 val(in):$(top)PNB019:JocPressure
use hwin 4320 4439 100 0 hwin#7
xform 0 4416 4480
p 4416 4480 100 2048 -1 val(in):$(top)PNB018:JocPressure
use hwin 4320 4471 100 0 hwin#5
xform 0 4416 4512
p 4416 4512 100 2048 -1 val(in):$(top)PNB012:JocPressure
use hwin 4320 4503 100 0 hwin#3
xform 0 4416 4544
p 4416 4544 100 2048 -1 val(in):$(top)PNB007:JocPressure
use hwin 5760 4519 100 0 hwin#27
xform 0 5856 4560
p 5856 4560 100 2048 -1 val(in):$(top)aosOn
use ecalcs 5120 4071 100 0 ecalcs#11
xform 0 5264 4336
p 5152 4048 100 0 1 CALC:(A<K)||(B<K)||(C<K)||G
p 4913 4502 100 0 0 DESC:Check preload pressures
p 5152 4016 100 0 1 SCAN:Passive
p 5248 4592 100 1024 -1 name:$(top)aos:preloadMon2
use ecalcs 4512 4071 100 0 ecalcs#2
xform 0 4656 4336
p 4544 4048 100 0 1 CALC:(A<K)||(B<K)||(C<K)
p 4305 4502 100 0 0 DESC:Check preload pressures
p 4544 4016 100 0 1 SCAN:2 second
p 4640 4592 100 1024 -1 name:$(top)aos:preloadMon1
use ecalcs 5952 4087 100 0 ecalcs#24
xform 0 6096 4352
p 6016 4064 100 0 1 CALC:A&&G
p 5745 4518 100 0 0 DESC:Preload causing problems
p 6016 4032 100 0 1 HIGH:1
p 6144 4032 100 0 1 HSV:MAJOR
p 6080 4608 100 1024 -1 name:$(top)aos:preloadAlarm
use eais 4064 4167 100 0 eais#1
xform 0 4192 4240
p 3853 4313 100 0 0 DESC:Threshold of low preload pressure
p 4160 4144 100 0 1 EGU:psi
p 4192 4304 100 1024 -1 name:$(top)aos:preloadThreshold
use ebis 5568 4311 100 0 ebis#0
xform 0 5696 4384
p 5395 4459 100 0 0 DESC:Preload Status
p 5632 4256 100 0 1 ONAM:Preload low
p 5824 4256 100 0 0 OSV:NO_ALARM
p 5632 4288 100 0 1 ZNAM:OK
p 5824 4288 100 0 0 ZSV:NO_ALARM
p 5696 4448 100 1024 -1 name:$(top)aos:preloadStatus
use bb200tr 3840 3496 -100 0 frame
xform 0 5120 4320
[comments]
