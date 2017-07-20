[schematic2]
uniq 127
[tools]
[detail]
s 5952 3360 100 0 Automatice pickup and put-down of mirror
s 6016 3424 100 0 pssRaiseLower
s 5776 3360 100 0 Gemini
s 5760 3408 100 0 John Maclean
[cell use]
use eais 5504 4103 100 0 eais#126
xform 0 5632 4176
p 5600 4032 100 0 1 EGU:ml
p 5664 4080 100 1024 1 name:$(top)pss:raiseLowerRetVol
use estringins 5504 5319 100 0 estringins#125
xform 0 5632 5392
p 5632 5456 100 1024 -1 name:$(top)pss:raiseLowerStatusMsg
use eais 4960 4103 100 0 eais#121
xform 0 5088 4176
p 4749 4249 100 0 0 DESC:Increment per movement
p 5040 4048 100 0 1 EGU:Seconds
p 5120 4096 100 1024 1 name:$(top)pss:raiseMotDelay
use eais 5504 4647 100 0 eais#118
xform 0 5632 4720
p 5293 4793 100 0 0 DESC:Load at which sector is 'lowered'
p 5584 4592 100 0 1 EGU:N
p 5664 4640 100 1024 1 name:$(top)pss:loweredLoad
use eais 4960 4647 100 0 eais#117
xform 0 5088 4720
p 4749 4793 100 0 0 DESC:Load at which sector is 'raised'
p 5040 4592 100 0 1 EGU:N
p 5120 4640 100 1024 1 name:$(top)pss:raisedLoad
use eais 4960 4359 100 0 eais#120
xform 0 5088 4432
p 4749 4505 100 0 0 DESC:Increment per movement
p 5040 4304 100 0 1 EGU:ml
p 5120 4352 100 1024 1 name:$(top)pss:raiseLowerInc
use eais 5504 4359 100 0 eais#124
xform 0 5632 4432
p 5584 4304 100 0 1 EGU:mm
p 5584 4272 100 0 1 PREC:3
p 5664 4336 100 1024 -1 name:$(top)pss:coarseTolerance
use embbis 5504 5063 100 0 embbis#122
xform 0 5632 5136
p 5408 5307 100 0 0 DESC:Raise/lower command input
p 5696 4896 100 0 1 FRST:Positioning
p 5568 4896 100 0 1 FRVL:4
p 5696 4864 100 0 1 FVST:Fine Positioning
p 5568 4864 100 0 1 FVVL:5
p 5696 4992 100 0 1 ONST:Busy
p 5568 4992 100 0 1 ONVL:1
p 5696 4928 100 0 1 THST:Overload
p 5856 4928 100 0 1 THSV:MAJOR
p 5568 4928 100 0 1 THVL:3
p 5696 4960 100 0 1 TWST:Timeout
p 5856 4960 100 0 1 TWSV:MAJOR
p 5568 4960 100 0 1 TWVL:2
p 5696 5024 100 0 1 ZRST:Ready
p 5568 5024 100 0 1 ZRVL:0
p 5648 5056 100 1024 1 name:$(top)pss:raiseLowerStatus
use embbis 4960 5063 100 0 embbis#116
xform 0 5088 5136
p 4864 5307 100 0 0 DESC:Raise/lower command input
p 5152 4992 100 0 1 ONST:Raise
p 5024 4992 100 0 1 ONVL:1
p 5152 4928 100 0 1 THST:Fill
p 5024 4928 100 0 1 THVL:3
p 5152 4960 100 0 1 TWST:Lower
p 5024 4960 100 0 1 TWVL:2
p 5152 5024 100 0 1 ZRST:Stop
p 5024 5024 100 0 1 ZRVL:0
p 5104 5056 100 1024 1 name:$(top)pss:raiseLower
use bc200tr 3168 3144 -100 0 frame
xform 0 4848 4448
[comments]
