[schematic2]
uniq 27
[tools]
[detail]
w 1066 571 100 0 n#1 efanouts.efanouts#56.LNK3 1040 560 1152 560 hwout.hwout#159.outp
w 1410 363 100 0 n#2 hwin.hwin#157.in 1440 352 1440 352 eseqs.figureseq.DOL4
w 1410 459 100 0 n#3 hwin.hwin#155.in 1440 448 1440 448 eseqs.figureseq.DOL1
w 1298 1699 100 0 n#4 hwin.hwin#154.in 1216 1696 1440 1696 esubs.esubs#113.INPB
w 1730 395 100 0 n#5 hwout.hwout#149.outp 1760 384 1760 384 eseqs.figureseq.LNK3
w 354 1003 100 0 n#6 hwin.hwin#147.in 384 992 384 992 ecad20.figure.INPP
w 2338 1603 100 0 n#7 ewaves.ewaves#143.FLNK 2240 1600 2496 1600 ewaves.ewaves#138.SLNK
w 1826 1579 100 0 n#8 esubs.esubs#113.FLNK 1728 1568 1984 1568 ewaves.ewaves#143.SLNK
w 1954 1611 100 0 n#9 ewaves.ewaves#143.INP 1984 1600 1984 1600 hwin.hwin#142.in
w 2466 1635 100 0 n#10 hwin.hwin#140.in 2496 1632 2496 1632 ewaves.ewaves#138.INP
w 1298 1731 100 0 n#11 hwin.hwin#136.in 1216 1728 1440 1728 esubs.esubs#113.INPA
w 1410 1003 100 0 n#12 hwin.hwin#134.in 1440 992 1440 992 eseqs.eseqs#90.DOL3
w 1442 1187 100 0 n#13 esubs.esubs#113.VAL 1728 1536 1792 1536 1792 1184 1152 1184 1152 960 1440 960 eseqs.eseqs#90.DOL4
w 1746 1219 100 0 n#14 eseqs.eseqs#90.LNK3 1760 992 2208 992 2208 1216 1344 1216 1344 1344 1440 1344 esubs.esubs#113.SLNK
w 1410 715 100 0 n#15 hwin.hwin#97.in 1440 704 1440 704 eseqs.eseqs#90.SDIS
w 1410 395 100 0 n#16 hwin.hwin#87.in 1440 384 1440 384 eseqs.figureseq.DOL3
w 1410 107 100 0 n#17 hwin.hwin#70.in 1440 96 1440 96 eseqs.figureseq.SDIS
w 1410 427 100 0 n#18 hwin.hwin#80.in 1440 416 1440 416 eseqs.figureseq.DOL2
w 1410 1067 100 0 n#19 hwin.hwin#94.in 1440 1056 1440 1056 eseqs.eseqs#90.DOL1
w 1248 747 100 0 n#20 efanouts.efanouts#56.LNK1 1040 624 1104 624 1104 736 1440 736 eseqs.eseqs#90.SLNK
w 1944 963 100 0 n#21 eseqs.eseqs#90.LNK4 1760 960 2176 960 junction
w 2172 747 100 0 n#21 eseqs.eseqs#90.LNK1 1760 1056 2176 1056 2176 448 junction
w 1984 451 100 0 n#21 eseqs.figureseq.LNK1 1760 448 2256 448 ecars.figureC.IVAL
w 1944 355 100 0 n#21 eseqs.figureseq.LNK4 1760 352 2176 352 2176 448 junction
w 1736 419 100 0 n#22 hwout.hwout#82.outp 1760 416 1760 416 eseqs.figureseq.LNK2
w 2672 450 100 0 n#23 ecars.figureC.VAL 2576 448 2816 448 outhier.VAL.p
w 2672 226 100 0 n#24 ecars.figureC.FLNK 2576 224 2816 224 outhier.FLNK.p
w 1100 355 100 0 n#25 efanouts.efanouts#56.LNK2 1040 592 1104 592 1104 128 1440 128 eseqs.figureseq.SLNK
w 728 548 100 0 n#26 ecad20.figure.STLK 704 544 800 544 efanouts.efanouts#56.SLNK
s 864 1440 100 0 to aoSlowLoop appear on this diagram.
s 864 1472 100 0 subroutine directly, hence no links
s 864 1504 100 0 the matrix mZernikes by the figureCAD
s 864 1536 100 0 Zernike coefficients are copied to
s 2560 80 100 256 Andrew Johnson
s 2560 32 100 256 RGO, Cambridge
s 2816 96 100 0 Gemini PCS
s 2800 32 100 0 FIGURE command
s 1024 1792 100 0 This parameter is overridden in
s 1024 1760 100 0 the pvload parameter file.
[cell use]
use bc200tr -112 -184 -100 0 frame
xform 0 1568 1120
use hwout 1760 343 100 0 hwout#149
xform 0 1856 384
p 1856 375 100 0 -1 val(outp):$(top)inPositionFigure .PP
use hwout 1760 375 100 0 hwout#82
xform 0 1856 416
p 1856 407 100 0 -1 val(outp):$(top)inPositionFigure .PP
use hwout 1152 519 100 0 hwout#159
xform 0 1248 560
p 1248 560 100 1536 -1 val(outp):$(top)aos:ZernikeSum .PP
use hwin 1272 952 100 0 hwin#134
xform 0 1344 992
p 1344 976 100 1280 -1 val(in):$(car_idle)
use hwin 1272 664 100 0 hwin#97
xform 0 1344 704
p 1344 688 100 1280 -1 val(in):$(top)simVSM
use hwin 1272 1016 100 0 hwin#94
xform 0 1344 1056
p 1344 1040 100 1280 -1 val(in):$(car_busy)
use hwin 1272 344 100 0 hwin#87
xform 0 1344 384
p 1344 368 100 1280 -1 val(in):1
use hwin 1272 56 100 0 hwin#70
xform 0 1344 96
p 1344 80 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1272 376 100 0 hwin#80
xform 0 1344 416
p 1344 400 100 1280 -1 val(in):0
use hwin 1024 1687 100 0 hwin#136
xform 0 1120 1728
p 1168 1728 75 768 -1 desc:Zernike scale factor
p 1120 1712 100 1280 -1 val(in):1.0
use hwin 2304 1591 100 0 hwin#140
xform 0 2400 1632
p 2400 1616 100 1280 -1 val(in):@*pFpwfs
use hwin 1792 1559 100 0 hwin#142
xform 0 1888 1600
p 1888 1584 100 1280 -1 val(in):@*pZernikes
use hwin 192 951 100 0 hwin#147
xform 0 288 992
p 288 976 100 1280 -1 val(in):$(top)aosOn
use hwin 1024 1655 100 0 hwin#154
xform 0 1120 1696
p 1168 1696 75 768 -1 desc:PSS in 6-zone mode
p 1120 1680 100 1280 -1 val(in):0.0
use hwin 1272 408 100 0 hwin#155
xform 0 1344 448
p 1344 432 100 1280 -1 val(in):$(car_busy)
use hwin 1272 312 100 0 hwin#157
xform 0 1344 352
p 1344 336 100 1280 -1 val(in):$(car_busy)
use ewaves 2496 1511 100 0 ewaves#138
xform 0 2624 1600
p 2503 1688 100 0 0 DESC:Integrated PWFS Force map
p 2496 1440 80 0 1 DTYP:Global Variable
p 2496 1504 100 0 1 EGU:N
p 2656 1472 100 0 1 FTVL:DOUBLE
p 2496 1472 100 0 1 NELM:120
p 2656 1504 100 0 1 PREC:2
p 2560 1680 100 0 -1 name:$(top)Fpwfs
use ewaves 1984 1479 100 0 ewaves#143
xform 0 2112 1568
p 1991 1656 100 0 0 DESC:Zernikes from PWFS
p 1984 1408 80 0 1 DTYP:Global Variable
p 1984 1472 100 0 1 EGU:Microns
p 2144 1440 100 0 1 FTVL:DOUBLE
p 1984 1440 100 0 1 NELM:14
p 2144 1472 100 0 1 PREC:2
p 2048 1648 100 0 -1 name:$(top)Zernikes
use esubs 1440 1255 100 0 esubs#113
xform 0 1584 1520
p 1283 1707 100 0 0 DESC:Active Optics PWFS Loop
p 1152 1374 100 0 0 INAM:nullSub
p 1488 1248 100 0 1 SNAM:aoSlowLoop
p 1456 1776 100 0 -1 name:$(top)aoSlowLoop
use eseqs 1440 647 100 0 eseqs#90
xform 0 1600 896
p 1552 1056 100 0 1 DLY1:0.0
p 1552 1024 100 0 1 DLY2:0.0
p 1552 992 100 0 1 DLY3:0.0
p 1552 960 100 0 1 DLY4:1.0
p 1600 1136 100 256 -1 name:$(top)exec:figureSeq
p 1408 1056 75 1280 -1 pproc(DOL1):NPP
p 1408 1024 75 1280 -1 pproc(DOL2):NPP
p 1408 992 75 1280 -1 pproc(DOL3):NPP
p 1408 960 75 1280 -1 pproc(DOL4):NPP
p 1760 1066 75 0 -1 pproc(LNK1):PP
p 1760 1034 75 0 -1 pproc(LNK2):PP
p 1760 1002 75 0 -1 pproc(LNK3):PP
p 1760 970 75 0 -1 pproc(LNK4):PP
use eseqs 1464 40 -100 0 figureseq
xform 0 1600 288
p 1552 448 100 0 1 DLY1:0.0
p 1552 416 100 0 1 DLY2:1.0
p 1552 384 100 0 1 DLY3:1.0
p 1552 352 100 0 1 DLY4:0.0
p 1056 -4 100 0 0 def(LNK1):0.000000000000000e+00
p 1856 414 100 0 0 def(LNK2):0.000000000000000e+00
p 1856 382 100 0 0 def(LNK3):0.000000000000000e+00
p 1056 -2276 100 0 0 def(LNK8):0.000000000000000e+00
p 1488 542 100 0 -1 name:$(top)exec:simFigureSeq
p 1760 458 75 0 -1 pproc(LNK1):PP
p 1760 426 75 0 -1 pproc(LNK2):PP
p 1760 394 75 0 -1 pproc(LNK3):PP
p 1760 362 75 0 -1 pproc(LNK4):PP
use ecad20 408 456 -100 0 figure
xform 0 544 1344
p 544 2344 100 0 0 FTVB:DOUBLE
p 544 2312 100 0 0 FTVC:DOUBLE
p 544 2280 100 0 0 FTVD:DOUBLE
p 544 2248 100 0 0 FTVE:DOUBLE
p 544 2216 100 0 0 FTVF:DOUBLE
p 544 2184 100 0 0 FTVG:DOUBLE
p 544 2152 100 0 0 FTVH:DOUBLE
p 544 2120 100 0 0 FTVI:DOUBLE
p 544 2088 100 0 0 FTVJ:DOUBLE
p 544 2056 100 0 0 FTVK:DOUBLE
p 544 2024 100 0 0 FTVL:DOUBLE
p 544 1992 100 0 0 FTVM:DOUBLE
p 544 1960 100 0 0 FTVN:DOUBLE
p 544 1928 100 0 0 FTVO:DOUBLE
p 496 2112 100 0 1 PREC:10
p 464 1902 100 0 1 SNAM:figureCAD
p 16 974 100 0 0 def(INPP):0.0
p 544 -1272 100 0 0 def(OUTA):0.0
p 544 1480 100 0 0 def(STLK):0.0
p 480 2238 100 0 -1 name:$(top)figure
use outhier 2808 408 100 0 VAL
xform 0 2800 448
use outhier 2808 184 100 0 FLNK
xform 0 2800 224
use efanouts 824 408 100 0 efanouts#56
xform 0 920 560
p 800 702 100 0 -1 name:$(top)exec:figurefan
use ecars 2280 168 -100 0 figureC
xform 0 2416 336
p 2336 510 100 0 -1 name:$(top)figureC
[comments]
