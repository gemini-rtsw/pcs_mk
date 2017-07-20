[schematic2]
uniq 175
[tools]
[detail]
w 2474 443 100 0 n#172 ebis.ebis#166.FLNK 2320 496 2416 496 2416 432 2592 432 ebos.ebos#163.SLNK
w 2426 475 100 0 n#171 ebis.ebis#166.VAL 2320 464 2592 464 ebos.ebos#163.DOL
w 2068 507 100 2 n#168 hwin.hwin#167.in 2064 512 2064 512 ebis.ebis#166.INP
w 2866 411 100 0 n#165 ebos.ebos#163.OUT 2848 400 2944 400 hwout.hwout#164.outp
s 3232 16 100 0 Control of PSS solenoid valve groups
s 3264 80 100 0 File: pssFill.sch
s 3024 16 100 0 RGO Cambridge
s 3024 80 100 0 John Maclean
s 2064 624 300 0 Pump Control
s 896 1344 300 0 Automatic Fill Control
[cell use]
use estringins 1056 807 100 0 estringins#174
xform 0 1184 880
p 1110 1046 100 0 0 DESC:Status of fill program
p 1296 800 100 1024 -1 name:$(top)pss:fillStatusMsg
use ebis 2064 407 100 0 ebis#166
xform 0 2192 480
p 2128 352 100 0 1 ONAM:OFF
p 2256 352 100 0 1 OSV:NO_ALARM
p 2128 320 100 0 1 PINI:YES
p 2128 384 100 0 1 ZNAM:ON
p 2256 384 100 0 1 ZSV:MINOR
p 2208 448 100 1024 -1 name:$(top)pssOilPump
use ebis 1056 1111 100 0 ebis#173
xform 0 1184 1184
p 883 1259 100 0 0 DESC:Control of fill program
p 1120 1040 100 0 1 ONAM:Start
p 1120 1072 100 0 1 ZNAM:Stop
p 1168 1104 100 1024 -1 name:$(top)pss:fill
use hwout 2944 359 100 0 hwout#164
xform 0 3040 400
p 3040 400 100 1536 -1 val(outp):#C0 S16
use hwin 1872 471 100 0 hwin#167
xform 0 1968 512
p 1968 512 100 2048 -1 val(in):1
use ebos 2592 343 100 0 ebos#163
xform 0 2720 432
p 2360 588 100 0 0 DESC:Oil fill pump control
p 2656 336 100 0 1 DTYP:XYCOM-240
p 2656 240 100 0 1 OMSL:closed_loop
p 2656 272 100 0 1 ONAM:OFF
p 2816 272 100 0 1 OSV:NO_ALARM
p 2672 176 100 0 0 PINI:NO
p 2656 304 100 0 1 ZNAM:ON
p 2816 304 100 0 1 ZSV:MINOR
p 2720 512 100 1024 -1 name:$(top)pssOilPumpOut
use pssVentValves 2456 1656 100 0 pssVentValves#162
xform 0 2656 1824
use pssAccumValves 1208 1656 100 0 pssAccumValves#161
xform 0 1408 1824
use pssFillValves 1848 1656 100 0 pssFillValves#160
xform 0 2048 1824
use bc200tr 432 -200 -100 0 frame
xform 0 2112 1104
[comments]
