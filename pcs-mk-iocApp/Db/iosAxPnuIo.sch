[schematic2]
uniq 16
[tools]
[detail]
w 1368 1227 100 0 n#1 eaos.eaos#63.FLNK 960 1216 1824 1216 1824 1632 2176 1632 ecalcs.ecalcs#68.SLNK
w 920 867 100 0 n#2 ecalcs.SimFilter.INPA 1536 800 1440 800 1440 864 448 864 eais.eai#31.VAL
w 636 1035 100 0 n#2 eaos.eaos#63.DOL 704 1216 640 1216 640 864 junction
w 1512 1099 100 0 n#2 ecalcs.ecalcs#68.INPB 2176 1984 1952 1984 1952 1088 1120 1088 1120 864 junction
w 1864 2027 100 0 n#3 eaos.PnuDemand.VAL 1600 2016 2176 2016 ecalcs.ecalcs#68.INPA
w 968 1155 100 0 n#4 eaos.eaos#63.OUT 960 1152 1024 1152 hwout.hwout#65.outp
w 604 1035 100 0 n#5 eaos.eaos#63.SLNK 704 1184 608 1184 608 896 448 896 eais.eai#31.FLNK
w 1464 715 100 0 n#6 hwin.hwin#59.in 1408 640 1440 640 1440 704 1536 704 ecalcs.SimFilter.INPD
w 2184 611 100 0 n#7 eaos.eaos#51.OUT 2176 608 2240 608 hwout.hwout#52.outp
w 1848 643 100 0 n#8 ecalcs.SimFilter.FLNK 1824 640 1920 640 eaos.eaos#51.SLNK
w 1208 2051 100 0 n#9 eais.Fdemand.VAL 1120 2048 1344 2048 eaos.PnuDemand.DOL
w 1448 387 100 0 n#10 hwin.hwin#45.in 1408 384 1536 384 ecalcs.SimFilter.SDIS
w 1448 739 100 0 n#11 hwin.hwin#43.in 1408 736 1536 736 ecalcs.SimFilter.INPC
w 1448 771 100 0 n#12 hwin.hwin#41.in 1408 768 1536 768 ecalcs.SimFilter.INPB
w 120 915 100 0 n#13 hwin.PnuLCAddr.in 96 912 192 912 eais.eai#31.INP
w 814 2099 100 0 n#14 hwin.Freduced.in 800 2096 864 2096 eais.Fdemand.INP
w 1614 1987 100 0 n#15 eaos.PnuDemand.OUT 1600 1984 1664 1984 hwout.PnuDmdAddr.outp
s 2096 2512 80 1536 $Id: iosAxPnuIo.sch,v 1.6 2005/06/09 21:30:39 gemvx Exp $
s 2112 256 100 0 RGO, Cambridge
s 2112 320 100 0 Andrew Johnson
s 1216 960 200 0 Pneumatic Load simulation
s -128 1088 200 0 Pneumatic Load Cell input
s 640 2336 200 0 Pneumatic Demand output
s 2336 320 100 0 iosAxPnuIo.sch
s 2336 256 100 0 Axial Node Pneumatic I/O
[cell use]
use bc200tr -480 40 -100 0 frame
xform 0 1200 1344
use ecalcs 1536 327 -100 0 SimFilter
xform 0 1680 592
p 1536 320 100 0 -1 CALC:A * B + C * D * (1 - B)
p 1552 848 100 0 0 DESC:Simulation filter
p 1536 254 100 0 1 DISV:0
p 1248 478 100 0 0 EGU:N
p 1536 288 100 0 1 SCAN:1 second
p 1488 768 100 0 0 def(INPB):0.000000000000000e+00
p 1536 848 100 0 -1 name:$(top)aos:simPLC$(box)
p 1536 768 75 1280 -1 palrm(INPB):NMS
p 1536 736 75 1280 -1 palrm(INPC):NMS
p 1504 768 75 1280 -1 pproc(INPB):NPP
p 1504 736 75 1280 -1 pproc(INPC):NPP
p 1248 639 100 0 0 typ(INPA):path
p 1248 607 100 0 0 typ(INPB):path
use ecalcs 2176 1543 100 0 ecalcs#68
xform 0 2320 1808
p 2336 1632 100 0 1 CALC:A-B
p 2448 1504 100 0 1 HHSV:MAJOR
p 2320 1536 100 0 1 HIGH:5.0
p 2320 1504 100 0 1 HIHI:10.0
p 2432 1536 100 0 1 HSV:MINOR
p 2432 1568 100 0 1 LLSV:MAJOR
p 2320 1568 100 0 1 LOLO:-10
p 2320 1600 100 0 1 LOW:-5.0
p 2432 1600 100 0 1 LSV:MINOR
p 2272 2064 100 1024 -1 name:$(top)ANB$(box):PnuError
use hwout 2240 567 100 0 hwout#52
xform 0 2336 608
p 2240 640 100 0 -1 val(outp):$(top)ANB$(box):PnuLoadCell.PROC
use hwout 1664 1943 -100 0 PnuDmdAddr
xform 0 1760 1984
p 1664 1936 100 0 -1 val(outp):CAN#ANB$(box):PnuDemand
use hwout 1024 1111 100 0 hwout#65
xform 0 1120 1152
p 1024 1184 100 0 -1 val(outp):@*pPnuLoadCells[$(box)]
use eaos 1920 551 100 0 eaos#51
xform 0 2048 640
p 1700 826 100 0 0 DESC:Forces PnuLoadCell to process
p 1856 544 100 0 0 def(OUT):0.00000000000000e+00
p 1920 720 100 0 -1 name:$(top)aos:simProc$(box)
use eaos 1152 1559 -100 0 PnuDemand
xform 0 1472 2016
p 1088 1486 100 0 0 ADEL:0.000000000000000e+00
p 1344 2352 100 0 0 DESC:Pneumatic Demand to box $(box)
p 1312 2062 100 0 0 DISS:NO_ALARM
p 1088 1710 100 0 0 DISV:1
p 1488 1872 100 0 1 DRVH:500
p 1344 1872 100 0 1 DRVL:-620
p 1344 1712 100 0 1 DTYP:CANbus
p 1344 1808 100 0 1 EGU:N
p 1488 1840 100 0 1 EGUF:620
p 1344 1840 100 0 1 EGUL:-620
p 1488 1616 100 0 1 EVNT:$(aosEvent)
p 1488 1776 100 0 1 HIGH:500
p 1488 1904 100 0 1 HOPR:500
p 1488 1744 100 0 1 HSV:MINOR
p 1280 2046 100 0 0 LINR:LINEAR
p 1344 1904 100 0 1 LOPR:-500
p 1344 1776 100 0 1 LOW:-386
p 1344 1744 100 0 1 LSV:MINOR
p 1344 1680 100 0 1 OMSL:closed_loop
p 1488 1808 100 0 1 PREC:2
p 1344 1616 100 0 1 SCAN:Event
p 1344 1648 75 0 1 SIML:$(top)simFull .NPP .NMS
p 1344 1680 80 0 0 SIOL:0.000000000e+00
p 1280 2416 100 0 0 Type:ao
p 1344 2096 100 0 -1 name:$(top)ANB$(box):PnuDemand
p 1344 2048 75 1280 -1 palrm(DOL):NMS
p 1824 2128 75 768 0 palrm(OUT):NMS
p 1312 2048 75 1280 -1 pproc(DOL):PP
p 1792 2128 75 768 0 pproc(OUT):NPP
p 1464 2354 100 0 0 primitive:eao
use eaos 704 1095 100 0 eaos#63
xform 0 832 1184
p 484 1370 100 0 0 DESC:Insert into array
p 832 992 100 0 1 DRVH:620
p 704 992 100 0 1 DRVL:-620
p 704 1088 80 0 1 DTYP:Global Variable
p 704 1056 100 0 1 EGU:N
p 832 1024 100 0 1 EGUF:620
p 704 1024 100 0 1 EGUL:-620
p 672 1294 100 0 0 HOPR:620
p 672 1262 100 0 0 LOPR:-620
p 832 1056 100 0 1 OMSL:closed_loop
p 448 1038 100 0 0 PREC:2
p 704 1264 100 0 -1 name:$(top)ios:PnuLC$(box)
use hwin 1216 343 100 0 hwin#45
xform 0 1312 384
p 1408 416 100 512 -1 val(in):$(top)simFull
use hwin 608 2055 -100 0 Freduced
xform 0 704 2096
p 800 2128 100 512 -1 val(in):@*pFreduced[$(box)]
use hwin -96 871 -100 0 PnuLCAddr
xform 0 0 912
p -151 943 100 512 -1 val(in):CAN#ANB$(box)PnuLoadCell
use hwin 1216 727 100 0 hwin#41
xform 0 1312 768
p 1408 800 100 512 -1 val(in):$(top)aos:simFeedback
use hwin 1216 695 100 0 hwin#43
xform 0 1312 736
p 1408 688 100 512 -1 val(in):$(top)aos:simFactor
use hwin 1216 599 100 0 hwin#59
xform 0 1312 640
p 1408 592 100 512 -1 val(in):$(top)ANB$(box):PnuDemand
use eais 0 471 -100 0 eai#31
xform 0 320 880
p 112 1168 100 0 0 DESC:Pneumatic load-cell, box $(box)
p 192 784 100 0 1 DTYP:CANbus
p 192 688 100 0 1 EGU:N
p 336 720 100 0 1 EGUF:620
p 192 720 100 0 1 EGUL:-620
p 336 656 100 0 1 HIGH:500
p 336 752 100 0 1 HOPR:620
p 336 624 100 0 1 HSV:MINOR
p 192 752 100 0 1 LOPR:-620
p 192 656 100 0 1 LOW:-500
p 192 624 100 0 1 LSV:MINOR
p 336 688 100 0 1 PREC:2
p 336 784 100 0 1 SCAN:I/O Intr
p 192 592 75 0 1 SIML:$(top)simFull .NPP .NMS
p 192 560 75 0 1 SIOL:$(top)aos:simPLC$(box) .NPP .NMS
p 128 1232 100 0 0 Type:ai
p 192 944 100 0 -1 name:$(top)ANB$(box):PnuLoadCell
p 0 912 75 1280 0 palrm(INP):NMS
p -32 912 75 1280 0 pproc(INP):NPP
use eais 864 1991 -100 0 Fdemand
xform 0 992 2064
p 653 2137 100 0 0 DESC:Freduced element
p 864 1984 75 0 1 DTYP:Global Variable
p 992 1952 100 0 1 EGU:N
p 992 1920 100 0 1 EGUF:620
p 864 1920 100 0 1 EGUL:-620
p 992 1856 100 0 1 HIGH:500
p 992 1888 100 0 1 HOPR:500
p 992 1824 100 0 1 HSV:MINOR
p 864 1888 100 0 1 LOPR:-500
p 864 1856 100 0 1 LOW:-386
p 864 1824 100 0 1 LSV:MINOR
p 864 1952 100 0 1 PREC:2
p 864 1792 100 0 1 SIMS:MINOR
p 864 2144 100 0 -1 name:$(top)aos:Freduced$(box)
p 864 2096 75 1280 0 palrm(INP):NMS
p 832 2096 75 1280 0 pproc(INP):NPP
[comments]
