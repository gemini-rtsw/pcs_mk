[schematic2]
uniq 191
[tools]
[detail]
w 1666 1867 100 0 n#190 hwin.hwin#189.in 1696 1856 1696 1856 eseqs.eseqs#180.DOL2
w 1666 1899 100 0 n#188 hwin.hwin#187.in 1696 1888 1696 1888 eseqs.eseqs#180.DOL1
w 2050 1867 100 0 n#186 eseqs.eseqs#180.LNK2 2016 1856 2144 1856 2144 1888 junction
w 2194 1899 100 0 n#186 eseqs.eseqs#180.LNK1 2016 1888 2432 1888 ecars.supportsC.IVAL
w 1666 1547 100 0 n#185 hwin.hwin#184.in 1696 1536 1696 1536 eseqs.eseqs#180.SDIS
w 1666 747 100 0 n#183 hwin.hwin#182.in 1696 736 1696 736 ecalcs.ecalcs#162.SDIS
w 1434 1571 100 0 n#181 efanouts.efanouts#175.LNK1 1232 1568 1696 1568 eseqs.eseqs#180.SLNK
w 1340 1147 100 0 n#179 efanouts.efanouts#175.LNK2 1232 1536 1344 1536 1344 768 1696 768 ecalcs.ecalcs#162.SLNK
w 866 1499 100 0 n#178 ecad4.ecad4#57.STLK 800 1488 992 1488 efanouts.efanouts#175.SLNK
w 1784 1251 100 0 n#62 ecalcs.ecalcs#162.VAL 1984 960 2016 960 2016 1248 1600 1248 1600 1152 1696 1152 ecalcs.ecalcs#162.INPA
w 1672 1123 100 0 n#60 hwin.hwin#167.in 1696 1120 1696 1120 ecalcs.ecalcs#162.INPB
w 2050 139 100 0 n#143 hwout.hwout#115.outp 2080 128 2080 128 ebos.ebos#114.OUT
w 1794 195 100 0 n#139 hwin.hwin#138.in 1824 192 1824 192 ebos.ebos#114.DOL
w 1026 195 100 0 n#137 hwin.hwin#136.in 1056 192 1056 192 ebos.ebos#112.DOL
w 290 195 100 0 n#140 hwin.hwin#134.in 320 192 320 192 ebos.ebos#106.DOL
w 1282 131 100 0 n#113 ebos.ebos#112.OUT 1312 128 1312 128 hwout.hwout#111.outp
w 546 131 100 0 n#107 hwout.hwout#89.outp 576 128 576 128 ebos.ebos#106.OUT
s 1120 2064 150 0 trigger the State Transitions.
s 1120 2112 150 0 functionality of this diagram is only to
s 1120 2160 150 0 cmdPark State Notation Program, thus the
s 1120 2208 150 0 This command is implemented as part of the
s 2832 48 100 0 SUPPORTS command
s 2880 112 100 0 Gemini PCS
s 2624 48 100 256 RGO, Cambridge
s 2624 96 100 256 Andrew Johnson
[cell use]
use hwin 1504 1815 100 0 hwin#189
xform 0 1600 1856
p 1600 1856 100 2048 -1 val(in):$(car_idle)
use hwin 1504 1847 100 0 hwin#187
xform 0 1600 1888
p 1600 1888 100 2048 -1 val(in):$(car_busy)
use hwin 1504 1495 100 0 hwin#184
xform 0 1600 1536
p 1600 1536 100 2048 -1 val(in):$(top)sinNotVSM
use hwin 1504 695 100 0 hwin#182
xform 0 1600 736
p 1600 736 100 2048 -1 val(in):$(top)simVSM
use eseqs 1696 1479 100 0 eseqs#180
xform 0 1856 1728
p 1808 1856 100 0 1 DLY2:1.0
use efanouts 992 1351 100 0 efanouts#175
xform 0 1112 1504
use hwin 128 151 100 0 hwin#134
xform 0 224 192
p 131 184 100 0 -1 val(in):0
use hwin 864 151 100 0 hwin#136
xform 0 960 192
p 867 184 100 0 -1 val(in):0
use hwin 1632 151 100 0 hwin#138
xform 0 1728 192
p 1635 184 100 0 -1 val(in):0
use hwin 1528 1080 100 0 hwin#167
xform 0 1600 1120
p 1507 1112 100 0 -1 val(in):1
use ecalcs 1696 679 100 0 ecalcs#162
xform 0 1840 944
p 1792 992 100 0 1 CALC:A+B
p 1489 1110 100 0 0 DESC:Trigger SNL code
p 1408 830 100 0 0 EGU:counts
p 1712 1200 100 0 -1 name:$(top)cmd:supportsTrig
use hwout 2080 87 100 0 hwout#115
xform 0 2176 128
p 2176 128 100 1536 -1 val(outp):$(top)statePassive .PP
use hwout 1312 87 100 0 hwout#111
xform 0 1408 128
p 1408 128 100 1536 -1 val(outp):$(top)stateActive .PP
use hwout 576 87 100 0 hwout#89
xform 0 672 128
p 672 128 100 1536 -1 val(outp):$(top)stateApss .PP
use ebos 1824 71 100 0 ebos#114
xform 0 1952 160
p 1592 316 100 0 0 DESC:Passive Supports On/Off state
p 1888 32 100 0 1 ONAM:ON
p 1888 64 100 0 1 ZNAM:OFF
p 1952 240 100 256 -1 name:$(top)pssOn
p 2080 128 75 768 -1 pproc(OUT):PP
use ebos 1056 71 100 0 ebos#112
xform 0 1184 160
p 824 316 100 0 0 DESC:Active Optics On/Off state
p 1120 32 100 0 1 ONAM:ON
p 1120 64 100 0 1 ZNAM:OFF
p 1184 240 100 256 -1 name:$(top)aosOn
p 1312 128 75 768 -1 pproc(OUT):PP
use ebos 320 71 100 0 ebos#106
xform 0 448 160
p 88 316 100 0 0 DESC:Air Pressure Supports On/Off state
p 384 32 100 0 1 ONAM:ON
p 384 64 100 0 1 ZNAM:OFF
p 448 240 100 256 -1 name:$(top)apssOn
p 576 128 75 768 -1 pproc(OUT):PP
use ecad4 504 1400 100 0 ecad4#57
xform 0 640 1776
p 544 2328 100 0 0 FTVA:STRING
p 544 2296 100 0 0 FTVB:LONG
p 544 2264 100 0 0 FTVC:LONG
p 544 1390 100 0 1 SNAM:supportsCAD
p 576 2158 100 0 -1 name:$(top)supports
p 800 1872 75 768 -1 pproc(OUTA):NPP
use bc200tr -48 -168 -100 0 frame
xform 0 1632 1136
use ecars 2456 1608 -100 0 supportsC
xform 0 2592 1776
p 2512 1950 100 0 -1 name:$(top)supportsC
[comments]
