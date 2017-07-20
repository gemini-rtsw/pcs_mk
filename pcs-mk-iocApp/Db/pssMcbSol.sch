[schematic2]
uniq 119
[tools]
[detail]
w -2296 498 100 0 n#116 hwin.M1_solStat.in -2368 496 -2176 496 ebis.ebis#118.INP
w -2296 -590 100 0 n#113 hwin.M2_solStat.in -2368 -592 -2176 -592 ebis.ebis#115.INP
w -2568 -1245 100 0 Ch2_SLNK inhier.Ch2_SLNK.P -2960 -1264 -2864 -1264 -2864 -1248 -2176 -1248 ebos.$(top)MCB$(box):M2:SolCtl.SLNK
w -2544 -205 100 0 Ch1_SLNK inhier.Ch1_SLNK.P -2960 -224 -2816 -224 -2816 -208 -2176 -208 ebos.$(top)MCB$(box):M1:SolCtl.SLNK
w -1918 -1278 100 0 n#110 ebos.$(top)MCB$(box):M2:SolCtl.OUT -1920 -1280 -1856 -1280 hwout.M2_solDmd.outp
w -1912 -238 100 0 n#99 ebos.$(top)MCB$(box):M1:SolCtl.OUT -1920 -240 -1856 -240 hwout.M1_solDmd.outp
w -2592 -174 100 0 n#85 inhier.Ch1In.P -2960 -176 -2176 -176 ebos.$(top)MCB$(box):M1:SolCtl.DOL
w -2592 -1212 100 0 n#46 inhier.Ch2In.P -2960 -1216 -2176 -1216 ebos.$(top)MCB$(box):M2:SolCtl.DOL
w -2296 -894 100 0 n#30 hwin.M2_solRbk.in -2368 -896 -2176 -896 ebis.$(top)MCB$(box):Ch2SolRbk.INP
w -2296 130 100 0 n#23 hwin.M1_solRbk.in -2368 128 -2176 128 ebis.$(top)MCB$(box):Ch1SolRbk.INP
s -640 -1488 100 0 Master Cylinder Node Box solenoid control
s -624 -1552 100 0 File: pssMcbSol.sch
s -832 -1488 100 0 John Maclean
s -832 -1552 100 0 RGO Cambridge
[cell use]
use ebis -2152 392 100 0 ebis#118
xform 0 -2048 464
p -2349 539 100 0 0 DESC:solenoid 1 demand read back
p -2288 590 100 0 0 DTYP:CANbus
p -2144 302 100 0 1 ONAM:ON
p -2144 366 100 0 1 SCAN:I/O Intr
p -2144 334 100 0 1 ZNAM:OFF
p -2160 542 100 0 -1 name:$(top)MCB$(box):Ch1SolStat
use hwin -2536 456 100 0 M1_solStat
xform 0 -2464 496
p -2784 478 100 0 -1 val(in):CAN#MCB$(box)$(I)
use ebis -2152 -696 100 0 ebis#115
xform 0 -2048 -624
p -2349 -549 100 0 0 DESC:solenoid 2 demand read back
p -2288 -498 100 0 0 DTYP:CANbus
p -2144 -786 100 0 1 ONAM:ON
p -2400 -722 100 0 0 PINI:NO
p -2144 -722 100 0 1 SCAN:I/O Intr
p -2144 -754 100 0 1 ZNAM:OFF
p -2144 -562 100 0 -1 name:$(top)MCB$(box):Ch2SolStat
use hwin -2536 -632 100 0 M2_solStat
xform 0 -2464 -592
p -2784 -610 100 0 -1 val(in):CAN#MCB$(box)$(I)
use ebos -2152 -296 100 0 $(top)MCB$(box):M1:SolCtl
xform 0 -2048 -208
p -2408 -52 100 0 0 DESC:Solenoid 1 demand
p -2144 -416 100 0 1 DTYP:CANbus
p -2144 -338 100 0 1 OMSL:supervisory
p -1872 -370 100 0 1 ONAM:ON
p -2144 -370 100 0 1 SIML:$(top)simFull
p -1872 -338 100 0 1 ZNAM:OFF
p -2144 -130 100 0 -1 name:$(top)MCB$(box):M1:SolCtl
p -2208 -176 75 1280 -1 pproc(DOL):NPP
use ebos -2152 -1336 100 0 $(top)MCB$(box):M2:SolCtl
xform 0 -2048 -1248
p -2408 -1092 100 0 0 DESC:Solenoid 2 demand
p -2144 -1424 100 0 1 DTYP:CANbus
p -2144 -1394 100 0 1 OMSL:supervisory
p -2496 -1394 100 0 0 ONAM:ON
p -2144 -1362 100 0 1 SIML:$(top)simFull
p -2496 -1362 100 0 0 ZNAM:OFF
p -2160 -1170 100 0 -1 name:$(top)MCB$(box):M2:SolCtl
use inhier -3088 -1280 100 0 Ch2_SLNK
xform 0 -2960 -1264
use inhier -3056 -1232 100 0 Ch2In
xform 0 -2960 -1216
use inhier -3056 -192 100 0 Ch1In
xform 0 -2960 -176
use inhier -3088 -240 100 0 Ch1_SLNK
xform 0 -2960 -224
use ebis -2152 24 100 0 $(top)MCB$(box):Ch1SolRbk
xform 0 -2048 96
p -2349 171 100 0 0 DESC:solenoid 1 demand read back
p -2288 222 100 0 0 DTYP:CANbus
p -2144 -66 100 0 1 ONAM:ON
p -2144 -2 100 0 1 SCAN:I/O Intr
p -2144 -34 100 0 1 ZNAM:OFF
p -2160 174 100 0 -1 name:$(top)MCB$(box):Ch1SolRbk
use ebis -2152 -1000 100 0 $(top)MCB$(box):Ch2SolRbk
xform 0 -2048 -928
p -2349 -853 100 0 0 DESC:solenoid 2 demand read back
p -2288 -802 100 0 0 DTYP:CANbus
p -2144 -1090 100 0 1 ONAM:ON
p -2400 -1026 100 0 0 PINI:NO
p -2144 -1026 100 0 1 SCAN:I/O Intr
p -2144 -1058 100 0 1 ZNAM:OFF
p -2144 -866 100 0 -1 name:$(top)MCB$(box):Ch2SolRbk
use hwin -2536 -936 100 0 M2_solRbk
xform 0 -2464 -896
p -2784 -914 100 0 -1 val(in):CAN#MCB$(box)$(I)
use hwin -2536 88 100 0 M1_solRbk
xform 0 -2464 128
p -2784 110 100 0 -1 val(in):CAN#MCB$(box)$(I)
use bc200tr -3424 -1768 -100 0 frame
xform 0 -1744 -464
use hwout -1832 -280 100 0 M1_solDmd
xform 0 -1760 -240
p -1648 -258 100 0 -1 val(outp):CAN#MCB$(box)$(I)
use hwout -1832 -1320 100 0 M2_solDmd
xform 0 -1760 -1280
p -1648 -1282 100 0 -1 val(outp):CAN#MCB$(box)$(I)
[comments]
