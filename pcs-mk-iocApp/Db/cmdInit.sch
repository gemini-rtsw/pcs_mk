[schematic2]
uniq 83
[tools]
[detail]
w 1028 1451 100 0 n#82 efanouts.efanouts#72.LNK2 944 1760 1024 1760 1024 1152 1440 1152 ecalcs.ecalcs#76.SLNK
w 1416 1131 100 0 n#81 hwin.hwin#80.in 1440 1120 1440 1120 ecalcs.ecalcs#76.SDIS
w 1416 1515 100 0 n#79 hwin.hwin#78.in 1440 1504 1440 1504 ecalcs.ecalcs#76.INPB
w 1528 1643 100 0 n#77 ecalcs.ecalcs#76.VAL 1728 1344 1760 1344 1760 1632 1344 1632 1344 1536 1440 1536 ecalcs.ecalcs#76.INPA
w 1168 1795 100 0 n#74 efanouts.efanouts#72.LNK1 944 1792 1440 1792 eseqs.resetseq.SLNK
w 616 1715 100 0 n#73 ecad2.reset.STLK 576 1712 704 1712 efanouts.efanouts#72.SLNK
w 1384 1763 100 0 n#71 hwin.hwin#70.in 1376 1760 1440 1760 eseqs.resetseq.SDIS
w 1824 2114 100 0 n#69 eseqs.resetseq.LNK1 1760 2112 1936 2112 ecars.resetC.IVAL
w 1784 2082 100 0 n#69 eseqs.resetseq.LNK2 1760 2080 1856 2080 1856 2112 junction
w 1384 2083 100 0 n#53 hwin.hwin#45.in 1376 2080 1440 2080 eseqs.resetseq.DOL2
w 1384 2114 100 0 n#52 hwin.hwin#42.in 1376 2112 1440 2112 eseqs.resetseq.DOL1
s 1920 1568 100 0 is all done in State Notation code.
s 1920 1600 100 0 The non-simulation work of this command
s 2848 96 100 0 File: cmdInit
s 2608 96 100 0 RGO, Cambridge
s 2608 144 100 0 Andy Foster
s 2848 32 100 0 10 Sept 96
s 3104 48 100 0 3
s 2960 160 100 0 Gemini PCS
s 3200 48 100 0 15
[cell use]
use hwin 1208 1720 100 0 hwin#70
xform 0 1280 1760
p 1280 1744 100 1280 -1 val(in):$(top)simNotVSM
use hwin 1208 2072 100 0 hwin#42
xform 0 1280 2112
p 1280 2096 100 1280 -1 val(in):$(car_busy)
use hwin 1208 2040 100 0 hwin#45
xform 0 1280 2080
p 1280 2064 100 1280 -1 val(in):$(car_idle)
use hwin 1248 1463 100 0 hwin#78
xform 0 1344 1504
p 1344 1504 100 2048 -1 val(in):1
use hwin 1272 1080 100 0 hwin#80
xform 0 1344 1120
p 1344 1104 100 1280 -1 val(in):$(top)simVSM
use ecalcs 1440 1063 100 0 ecalcs#76
xform 0 1584 1328
p 1504 1056 100 0 1 CALC:A+B
p 1600 1568 100 1024 -1 name:$(top)cmd:initTrig
use efanouts 728 1576 100 0 efanouts#72
xform 0 824 1728
p 704 1886 100 0 -1 name:$(top)exec:initFan
use bc200tr 16 -120 -100 0 frame
xform 0 1696 1184
use ecad2 280 1624 -100 0 reset
xform 0 416 1936
p 336 2110 100 0 1 SNAM:initCAD
p 320 -1224 100 0 0 def(OUTA):0.0
p 368 2254 100 0 -1 name:$(top)init
use eseqs 1464 1704 -100 0 resetseq
xform 0 1600 1952
p 1056 2142 100 0 0 DISV:1
p 1056 -196 100 0 0 DLY1:0.0
p 1552 1742 100 0 1 DLY2:1.0
p 1056 1660 100 0 0 def(LNK1):0.0
p 1056 1596 100 0 0 def(LNK2):0.0
p 1504 2206 100 0 -1 name:$(top)exec:initSeqSim
p 1760 2122 75 0 -1 pproc(LNK1):PP
p 1760 2090 75 0 -1 pproc(LNK2):PP
use ecars 1960 1832 -100 0 resetC
xform 0 2096 2000
p 2032 2174 100 0 -1 name:$(top)initC
[comments]
