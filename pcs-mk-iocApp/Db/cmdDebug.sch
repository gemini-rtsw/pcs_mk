[schematic2]
uniq 114
[tools]
[detail]
w 2306 1443 100 0 n#113 hwin.hwin#88.in 2336 1440 2336 1440 esubs.esubs#86.SDIS
w 1730 1451 100 0 n#110 hwout.hwout#109.outp 1760 1440 1760 1440 eseqs.eseqs#81.LNK3
w 1720 1859 100 0 n#85 junction 1152 1440 1152 1856 2336 1856 esubs.esubs#86.INPA
w 2018 1475 100 0 n#108 esubs.esubs#86.SLNK 2336 1472 1760 1472 eseqs.eseqs#81.LNK2
w 1416 1411 100 0 n#94 hwin.hwin#93.in 1440 1408 1440 1408 eseqs.eseqs#81.DOL4
w 1128 1443 100 0 n#85 ecad2.debug.VALB 864 1440 1440 1440 eseqs.eseqs#81.DOL3
w 1000 1219 100 0 n#70 ecad2.debug.STLK 864 1216 1184 1216 1184 1184 1440 1184 eseqs.eseqs#81.SLNK
w 1896 1411 100 0 n#63 eseqs.eseqs#81.LNK4 1760 1408 2080 1408 junction
w 2076 1275 100 0 n#63 eseqs.eseqs#81.LNK1 1760 1504 2080 1504 2080 1056 2336 1056 ecars.debugC.IVAL
w 1416 1507 100 0 n#77 hwin.hwin#83.in 1440 1504 1440 1504 eseqs.eseqs#81.DOL1
s 2816 112 100 0 DEBUG command
s 2832 176 100 0 Gemini PCS
s 2496 128 100 0 RGO, Cambridge
s 2512 176 100 0 Andy Foster
[cell use]
use hwout 1760 1399 100 0 hwout#109
xform 0 1856 1440
p 1856 1424 100 768 -1 val(outp):$(top)debugS .PP
use hwin 1272 1368 100 0 hwin#93
xform 0 1344 1408
p 1344 1392 100 1280 -1 val(in):$(car_idle)
use hwin 1272 1464 100 0 hwin#83
xform 0 1344 1504
p 1344 1488 100 1280 -1 val(in):$(car_busy)
use hwin 2168 1400 100 0 hwin#88
xform 0 2240 1440
p 2240 1424 100 1280 -1 val(in):$(top)simVSM
use esubs 2360 1384 100 0 esubs#86
xform 0 2480 1648
p 2448 1422 100 0 1 INAM:debugSubIni
p 2448 1390 100 0 1 SNAM:debugSub
p 2288 1918 100 0 1 name:$(top)exec:debugSub
use eseqs 1464 1096 -100 0 eseqs#81
xform 0 1600 1344
p 1056 -804 100 0 0 DLY1:0.0
p 1552 1118 100 0 0 DLY2:0.0
p 1552 1150 100 0 1 DLY3:1.0
p 1488 1598 100 0 -1 name:$(top)exec:Debugseq
p 1760 1514 75 0 -1 pproc(LNK1):PP
p 1760 1482 75 0 -1 pproc(LNK2):PP
p 1760 1450 75 0 -1 pproc(LNK3):PP
p 1760 1418 75 0 -1 pproc(LNK4):PP
use bc200tr -96 -104 -100 0 frame
xform 0 1584 1200
use ecad2 568 1128 -100 0 debug
xform 0 704 1440
p 608 1896 100 0 0 FTVB:LONG
p 624 1550 100 0 1 SNAM:debugCAD
p 656 1774 100 0 -1 name:$(top)debug
use ecars 2360 776 -100 0 debugC
xform 0 2496 944
p 2432 1118 100 0 -1 name:$(top)debugC
[comments]
