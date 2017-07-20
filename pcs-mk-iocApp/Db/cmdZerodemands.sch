[schematic2]
uniq 106
[tools]
[detail]
w 2644 1355 100 2 n#105 hwout.hwout#100.outp 2640 1360 2640 1360 efanouts.efanouts#102.LNK2
w 2644 1387 100 2 n#104 hwout.hwout#88.outp 2640 1392 2640 1392 efanouts.efanouts#102.LNK1
w 2338 1323 100 0 n#103 esubs.esubs#71.FLNK 2336 1312 2400 1312 efanouts.efanouts#102.SLNK
w 2576 755 100 0 n#98 eseqs.eseqs#78.LNK3 2544 752 2656 752 hwout.hwout#99.outp
w 2144 755 100 0 n#96 hwin.hwin#97.in 2112 752 2224 752 eseqs.eseqs#78.DOL3
w 2576 787 100 0 n#94 eseqs.eseqs#78.LNK2 2544 784 2656 784 hwout.hwout#95.outp
w 1416 1419 100 0 n#93 hwin.hwin#92.in 1440 1408 1440 1408 eseqs.eseqs#62.DOL4
w 1416 1515 100 0 n#91 hwin.hwin#90.in 1440 1504 1440 1504 eseqs.eseqs#62.DOL1
w 2576 819 100 0 n#85 eseqs.eseqs#78.LNK1 2544 816 2656 816 hwout.hwout#87.outp
w 2144 787 100 0 n#83 hwin.hwin#81.in 2112 784 2224 784 eseqs.eseqs#78.DOL2
w 2144 818 100 0 n#82 hwin.hwin#80.in 2112 816 2224 816 eseqs.eseqs#78.DOL1
w 1890 992 100 0 n#79 eseqs.eseqs#62.LNK3 1760 1440 1888 1440 1888 496 2224 496 eseqs.eseqs#78.SLNK
w 1544 1059 100 0 n#70 ecad2.supports.VALB 704 1888 1088 1888 1088 1056 2048 1056 esubs.esubs#71.SDIS
w 1888 466 100 0 n#70 junction 1600 1056 1600 464 2224 464 eseqs.eseqs#78.SDIS
w 1860 2043 100 0 n#76 junction 1856 2032 1856 2064 junction
w 1784 1411 100 0 n#76 eseqs.eseqs#62.LNK4 1760 1408 1856 1408 1856 1504 junction
w 1852 1763 100 0 n#76 eseqs.eseqs#62.LNK1 1760 1504 1856 1504 1856 2032 1760 2032 eseqs.supportsseq.LNK2
w 2064 2067 100 0 n#76 eseqs.supportsseq.LNK1 1760 2064 2416 2064 ecars.supportsC.IVAL
w 1916 1275 100 0 n#72 eseqs.eseqs#62.LNK2 1760 1472 1920 1472 1920 1088 2048 1088 esubs.esubs#71.SLNK
w 1052 1443 100 0 n#65 efanouts.efanouts#49.LNK2 1008 1712 1056 1712 1056 1184 1440 1184 eseqs.eseqs#62.SLNK
w 1416 1155 100 0 n#64 hwin.hwin#63.in 1440 1152 1440 1152 eseqs.eseqs#62.SDIS
w 1416 1715 100 0 n#55 hwin.hwin#54.in 1440 1712 1440 1712 eseqs.supportsseq.SDIS
w 1200 1747 100 0 n#53 efanouts.efanouts#49.LNK1 1008 1744 1440 1744 eseqs.supportsseq.SLNK
w 712 1667 100 0 n#50 ecad2.supports.STLK 704 1664 768 1664 efanouts.efanouts#49.SLNK
w 1416 2035 100 0 n#34 hwin.hwin#19.in 1440 2032 1440 2032 eseqs.supportsseq.DOL2
w 1416 2067 100 0 n#33 hwin.hwin#16.in 1440 2064 1440 2064 eseqs.supportsseq.DOL1
s 2480 336 100 0 Clear input is then cleared for next time sumDemand is processed.
s 2480 368 100 0 Causes sumDemand to process with clear input set.
s 2896 0 100 0 10 Sept 96
s 2672 112 100 0 Andy Foster
s 2640 48 100 0 RGO, Cambridge
s 2992 112 100 0 Gemini PCS
s 2960 48 100 0 ZERODEMANDS command
s 3136 -16 100 0 12
s 3248 -16 100 0 15
[cell use]
use efanouts 2424 1176 100 0 efanouts#102
xform 0 2520 1328
p 2368 1470 100 0 -1 name:$(top)exec:zeroFigureFan
use hwout 2680 712 100 0 hwout#99
xform 0 2752 752
p 2752 736 100 768 -1 val(outp):$(top)pss:clearDemand .PP
use hwout 2680 744 100 0 hwout#95
xform 0 2752 784
p 2752 768 100 768 -1 val(outp):$(top)pss:sumDemand.PROC .PP
use hwout 2680 776 100 0 hwout#87
xform 0 2752 816
p 2752 800 100 768 -1 val(outp):$(top)pss:clearDemand .PP
use hwout 2640 1351 100 0 hwout#88
xform 0 2736 1392
p 2736 1376 100 768 -1 val(outp):$(top)Fpwfs
use hwout 2640 1319 100 0 hwout#100
xform 0 2736 1360
p 2736 1360 100 1536 -1 val(outp):$(top)aos:ZernikeSum .PP
use hwin 1944 712 100 0 hwin#97
xform 0 2016 752
p 1923 744 100 0 -1 val(in):0
use hwin 1272 1368 100 0 hwin#92
xform 0 1344 1408
p 1344 1392 100 1280 -1 val(in):$(car_idle)
use hwin 1272 1464 100 0 hwin#90
xform 0 1344 1504
p 1344 1488 100 1280 -1 val(in):$(car_busy)
use hwin 1272 1112 100 0 hwin#63
xform 0 1344 1152
p 1344 1136 100 1280 -1 val(in):$(top)simVSM
use hwin 1272 1672 100 0 hwin#54
xform 0 1344 1712
p 1344 1696 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1272 1992 100 0 hwin#19
xform 0 1344 2032
p 1344 2016 100 1280 -1 val(in):$(car_idle)
use hwin 1272 2024 100 0 hwin#16
xform 0 1344 2064
p 1344 2048 100 1280 -1 val(in):$(car_busy)
use hwin 1944 776 100 0 hwin#80
xform 0 2016 816
p 1923 808 100 0 -1 val(in):1
use hwin 1944 744 100 0 hwin#81
xform 0 2016 784
p 1923 776 100 0 -1 val(in):1
use ecad2 408 1576 -100 0 supports
xform 0 544 1888
p 624 1952 50 2048 -1 FTVA:STRING
p 624 1888 50 2048 -1 FTVB:LONG
p 416 1566 100 0 1 SNAM:zerodemandsCAD
p 448 -1272 100 0 0 def(OUTA):0.0
p 464 2206 100 0 -1 name:$(top)zerodemands
use eseqs 1440 1095 100 0 eseqs#62
xform 0 1600 1344
p 1552 1504 100 0 1 DLY1:0.0
p 1552 1472 100 0 1 DLY2:0.0
p 1552 1440 100 0 1 DLY3:0.0
p 1552 1408 100 0 1 DLY4:1.0
p 1472 1584 100 0 -1 name:$(top)exec:0demandsSeq
p 1760 1514 75 0 -1 pproc(LNK1):PP
p 1760 1482 75 0 -1 pproc(LNK2):PP
p 1760 1450 75 0 -1 pproc(LNK3):PP
p 1760 1418 75 0 -1 pproc(LNK4):PP
use eseqs 1464 1656 -100 0 supportsseq
xform 0 1600 1904
p 1552 2064 100 0 1 DLY1:0.0
p 1552 2032 100 0 1 DLY2:1.0
p 1056 1612 100 0 0 def(LNK1):0.0
p 1056 1548 100 0 0 def(LNK2):0.0
p 1488 2142 100 0 -1 name:$(top)exec:sim0demandsSeq
p 1760 2074 75 0 -1 pproc(LNK1):PP
p 1760 2042 75 0 -1 pproc(LNK2):PP
use eseqs 2248 408 100 0 eseqs#78
xform 0 2384 656
p 2336 414 100 0 1 DISV:0
p 1840 -1492 100 0 0 DLY1:0.0e+00
p 2240 910 100 0 1 name:$(top)exec:zeroDefinition
p 2192 816 75 1280 -1 pproc(DOL1):NPP
p 2192 784 75 1280 -1 pproc(DOL2):NPP
p 2544 826 75 0 -1 pproc(LNK1):PP
p 2544 794 75 0 -1 pproc(LNK2):PP
p 2560 752 75 1024 -1 pproc(LNK3):PP
use esubs 2048 999 100 0 esubs#71
xform 0 2192 1264
p 1891 1451 100 0 0 DESC:Zero Figure subroutine
p 1760 1118 100 0 0 INAM:nullSub
p 2080 992 100 0 1 SNAM:aoZeroFigure
p 2048 1520 100 0 -1 name:$(top)exec:zeroFigure
use bc200tr 64 -168 -100 0 frame
xform 0 1744 1136
use efanouts 792 1528 100 0 efanouts#49
xform 0 888 1680
p 736 1822 100 0 -1 name:$(top)exec:zerodemandsfan
use ecars 2440 1784 -100 0 supportsC
xform 0 2576 1952
p 2496 2126 100 0 -1 name:$(top)zerodemandsC
[comments]
