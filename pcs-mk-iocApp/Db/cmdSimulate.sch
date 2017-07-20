[schematic2]
uniq 200
[tools]
[detail]
w 1828 1011 100 0 n#199 ebis.ebis#194.SLNK 2176 784 1824 784 1824 1248 1728 1248 egenSub.egenSub#191.OUTH
w 1860 1139 100 0 n#198 ebis.ebis#195.SLNK 2176 976 1856 976 1856 1312 1728 1312 egenSub.egenSub#191.OUTG
w 2146 827 100 0 n#193 ebis.ebis#194.INP 2176 816 2176 816 hwin.hwin#197.in
w 2146 1019 100 0 n#192 ebis.ebis#195.INP 2176 1008 2176 1008 hwin.hwin#196.in
w 1234 803 100 0 n#182 eseqs.eseqs#74.DOL4 896 1312 768 1312 768 800 1760 800 1760 1024 1728 1024 egenSub.egenSub#191.VAL
w 2146 1227 100 0 n#180 hwin.hwin#179.in 2176 1216 2176 1216 ebis.ebis#151.INP
w 2146 1611 100 0 n#178 hwin.hwin#177.in 2176 1600 2176 1600 ebis.ebis#149.INP
w 2146 1995 100 0 n#176 hwin.hwin#175.in 2176 1984 2176 1984 ebis.ebis#152.INP
w 2146 2187 100 0 n#174 hwin.hwin#173.in 2176 2176 2176 2176 ebis.ebis#153.INP
w 2146 1803 100 0 n#172 hwin.hwin#171.in 2176 1792 2176 1792 ebis.ebis#144.INP
w 2146 1419 100 0 n#170 hwin.hwin#169.in 2176 1408 2176 1408 ebis.ebis#150.INP
w 2114 547 100 0 n#168 hwin.hwin#167.in 2144 544 2144 544 embbos.embbos#163.DOL
w 1340 923 100 0 n#166 eseqs.eseqs#74.LNK3 1216 1344 1344 1344 1344 512 2144 512 embbos.embbos#163.SLNK
w 2370 515 100 0 n#165 hwout.hwout#164.outp 2400 512 2400 512 embbos.embbos#163.OUT
w 1308 843 100 0 n#181 eseqs.eseqs#74.LNK4 1216 1312 1312 1312 1312 384 1408 384 ecars.simulateC.IVAL
w 1234 1411 100 0 n#181 eseqs.eseqs#74.LNK1 1216 1408 1312 1408 1312 1312 junction
w 770 1571 100 0 n#124 ecad2.simulate.VALB 512 1568 1088 1568 1088 1696 1440 1696 egenSub.egenSub#191.INPA
w 738 1347 100 0 n#124 junction 640 1568 640 1344 896 1344 eseqs.eseqs#74.DOL3
w 2002 1187 100 0 n#158 egenSub.egenSub#191.OUTF 1728 1376 1888 1376 1888 1184 2176 1184 ebis.ebis#151.SLNK
w 2018 1379 100 0 n#157 egenSub.egenSub#191.OUTE 1728 1440 1920 1440 1920 1376 2176 1376 ebis.ebis#150.SLNK
w 2018 1571 100 0 n#156 egenSub.egenSub#191.OUTD 1728 1504 1920 1504 1920 1568 2176 1568 ebis.ebis#149.SLNK
w 1820 1915 100 0 n#155 egenSub.egenSub#191.OUTA 1728 1696 1824 1696 1824 2144 2176 2144 ebis.ebis#153.SLNK
w 1852 1787 100 0 n#154 egenSub.egenSub#191.OUTB 1728 1632 1856 1632 1856 1952 2176 1952 ebis.ebis#152.SLNK
w 2002 1763 100 0 n#148 egenSub.egenSub#191.OUTC 1728 1568 1888 1568 1888 1760 2176 1760 ebis.ebis#144.SLNK
w 1266 1379 100 0 n#159 eseqs.eseqs#74.LNK2 1216 1376 1376 1376 1376 1024 1440 1024 egenSub.egenSub#191.SLNK
w 712 1091 100 0 n#92 eseqs.eseqs#74.SLNK 896 1088 576 1088 576 1344 512 1344 ecad2.simulate.STLK
w 872 1411 100 0 n#77 hwin.hwin#75.in 896 1408 896 1408 eseqs.eseqs#74.DOL1
s 2528 960 150 0 in either FULL or FAST simulate modes
s 2528 1008 150 0 simFull and simNotFull are triggered
s 2784 112 100 0 SIMULATE command
s 2832 176 100 0 Gemini PCS
s 2480 128 100 0 RGO, Cambridge
s 2480 176 100 0 Andrew Johnson
[cell use]
use hwin 1984 775 100 0 hwin#197
xform 0 2080 816
p 1987 808 100 0 -1 val(in):1
use hwin 1984 967 100 0 hwin#196
xform 0 2080 1008
p 1987 1000 100 0 -1 val(in):0
use ebis 2176 903 100 0 ebis#195
xform 0 2304 976
p 2003 1051 100 0 0 DESC:Simulate Full logical
p 2304 896 100 0 1 ONAM:FULL
p 2176 896 100 0 1 ZNAM:not
p 2208 1040 100 0 -1 name:$(top)simFull
use ebis 2176 711 100 0 ebis#194
xform 0 2304 784
p 2003 859 100 0 0 DESC:Simulate not Full logical
p 2304 704 100 0 1 ONAM:not
p 2176 704 100 0 1 ZNAM:FULL
p 2208 848 100 0 -1 name:$(top)simNotFull
use egenSub 1440 935 100 0 egenSub#191
xform 0 1584 1360
p 1440 864 100 0 1 INAM:simulateIni
p 1440 896 100 0 1 SNAM:simulateSub
p 1552 928 100 1024 -1 name:$(top)exec:simulateSub
p 1728 1706 75 0 -1 pproc(OUTA):PP
p 1728 1642 75 0 -1 pproc(OUTB):PP
p 1728 1578 75 0 -1 pproc(OUTC):PP
p 1728 1514 75 0 -1 pproc(OUTD):PP
p 1728 1450 75 0 -1 pproc(OUTE):PP
p 1728 1386 75 0 -1 pproc(OUTF):PP
p 1728 1322 75 0 -1 pproc(OUTG):PP
p 1728 1258 75 0 -1 pproc(OUTH):PP
use hwin 1984 1175 100 0 hwin#179
xform 0 2080 1216
p 1987 1208 100 0 -1 val(in):1
use hwin 1984 1559 100 0 hwin#177
xform 0 2080 1600
p 1987 1592 100 0 -1 val(in):1
use hwin 1984 1943 100 0 hwin#175
xform 0 2080 1984
p 1987 1976 100 0 -1 val(in):1
use hwin 1984 2135 100 0 hwin#173
xform 0 2080 2176
p 1987 2168 100 0 -1 val(in):0
use hwin 1984 1751 100 0 hwin#171
xform 0 2080 1792
p 1987 1784 100 0 -1 val(in):0
use hwin 1984 1367 100 0 hwin#169
xform 0 2080 1408
p 1987 1400 100 0 -1 val(in):0
use hwin 1952 503 100 0 hwin#167
xform 0 2048 544
p 1955 536 100 0 -1 val(in):0
use hwin 704 1367 100 0 hwin#75
xform 0 800 1408
p 800 1392 100 1280 -1 val(in):$(car_busy)
use ebis 2176 1687 100 0 ebis#144
xform 0 2304 1760
p 2003 1835 100 0 0 DESC:Simulate Fast logical
p 2304 1680 100 0 1 ONAM:FAST
p 2176 1680 100 0 1 ZNAM:not
p 2208 1824 100 0 -1 name:$(top)simFast
use ebis 2176 1495 100 0 ebis#149
xform 0 2304 1568
p 2003 1643 100 0 0 DESC:Simulate not Fast logical
p 2304 1488 100 0 1 ONAM:not
p 2176 1488 100 0 1 ZNAM:FAST
p 2208 1632 100 0 -1 name:$(top)simNotFast
use ebis 2176 1303 100 0 ebis#150
xform 0 2304 1376
p 2003 1451 100 0 0 DESC:Simulate Full logical
p 2304 1296 100 0 1 ONAM:FULL
p 2176 1296 100 0 1 ZNAM:not
p 2208 1440 100 0 -1 name:$(top)simFullOnly
use ebis 2176 1111 100 0 ebis#151
xform 0 2304 1184
p 2003 1259 100 0 0 DESC:Simulate not Full logical
p 2304 1104 100 0 1 ONAM:not
p 2176 1104 100 0 1 ZNAM:FULL
p 2208 1248 100 0 -1 name:$(top)simNotFullOnly
use ebis 2176 1879 100 0 ebis#152
xform 0 2304 1952
p 2003 2027 100 0 0 DESC:Simulate not VSM logical
p 2304 1872 100 0 1 ONAM:not
p 2176 1872 100 0 1 ZNAM:VSM
p 2208 2016 100 0 -1 name:$(top)simNotVSM
use ebis 2176 2071 100 0 ebis#153
xform 0 2304 2144
p 2003 2219 100 0 0 DESC:Simulate VSM logical
p 2304 2064 100 0 1 ONAM:VSM
p 2176 2064 100 0 1 ZNAM:not
p 2208 2208 100 0 -1 name:$(top)simVSM
use hwout 2400 471 100 0 hwout#164
xform 0 2496 512
p 2496 544 100 0 -1 val(outp):$(top)simulateS .PP
use embbos 2168 424 -100 0 embbos#163
xform 0 2272 512
p 2080 731 100 0 0 DESC:Simulate valid modes
p 2144 352 100 0 1 ONST:VSM
p 2304 352 100 0 0 ONVL:1
p 2304 352 100 0 1 THST:FULL
p 2304 288 100 0 0 THVL:3
p 2304 384 100 0 1 TWST:FAST
p 2304 320 100 0 0 TWVL:2
p 2144 384 100 0 1 ZRST:NONE
p 2304 384 100 0 0 ZRVL:0
p 1953 101 100 0 0 def(FLNK):0.000000000000000e+00
p 1953 96 100 0 0 def(OUT):0.000000000000000e+00
p 2176 590 100 0 -1 name:$(top)simMode
p 2400 512 75 768 -1 pproc(OUT):PP
use bc200tr -16 -104 -100 0 frame
xform 0 1664 1200
use eseqs 896 999 100 0 eseqs#74
xform 0 1056 1248
p 542 1545 100 0 0 DESC:CAR Time sequencing
p 1008 1408 100 0 1 DLY1:0.0
p 1008 1376 100 0 1 DLY2:0.0
p 1008 1344 100 0 1 DLY3:0.0
p 1008 1312 100 0 1 DLY4:0.5
p 944 990 100 0 0 def(LNK3):0.000000000000000e+00
p 896 1488 100 0 -1 name:$(top)exec:simulateSeq
p 896 1408 75 1280 -1 palrm(DOL1):NMS
p 1248 1408 75 768 -1 palrm(LNK1):NMS
p 1248 1376 75 768 -1 palrm(LNK2):NMS
p 1248 1344 75 768 -1 palrm(LNK3):NMS
p 1216 1408 75 768 -1 pproc(LNK1):PP
p 1216 1376 75 768 -1 pproc(LNK2):PP
p 1216 1344 75 768 -1 pproc(LNK3):PP
p 1216 1322 75 0 -1 pproc(LNK4):PP
use ecad2 216 1256 -100 0 simulate
xform 0 352 1568
p 256 2312 100 0 0 DESC:Simulate CAD
p 256 2024 100 0 0 FTVB:LONG
p 256 1246 100 0 1 SNAM:simulateCAD
p 256 -1592 100 0 0 def(OUTA):0.0
p 272 1870 100 0 -1 name:$(top)simulate
use ecars 1432 104 -100 0 simulateC
xform 0 1568 272
p 1472 432 100 0 -1 name:$(top)simulateC
[comments]
