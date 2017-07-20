[schematic2]
uniq 90
[tools]
[detail]
w 1864 2115 100 0 n#79 hwin.hwin#78.in 1888 2112 1888 2112 ebis.ebis#75.INP
w 1864 2051 100 0 n#77 hwin.hwin#67.in 1888 2048 1888 2048 ebis.ebis#75.SDIS
w 1720 2083 100 0 n#76 eseqs.elev_sourceseq.LNK2 1440 2176 1600 2176 1600 2080 1888 2080 ebis.ebis#75.SLNK
w 936 2179 100 0 n#74 ecad2.elev_source.VALB 640 2112 800 2112 800 2176 1120 2176 eseqs.elev_sourceseq.DOL2
w 1096 2155 100 0 n#73 hwin.hwin#19.in 1120 2144 1120 2144 eseqs.elev_sourceseq.DOL3
w 1896 2211 100 0 n#66 eseqs.elev_sourceseq.LNK1 1440 2208 2400 2208 ecars.elev_sourceC.IVAL
w 1464 2147 100 0 n#66 eseqs.elev_sourceseq.LNK3 1440 2144 1536 2144 1536 2208 junction
w 856 1891 100 0 n#65 ecad2.elev_source.STLK 640 1888 1120 1888 eseqs.elev_sourceseq.SLNK
w 1096 2211 100 0 n#44 hwin.hwin#16.in 1120 2208 1120 2208 eseqs.elev_sourceseq.DOL1
s 2464 336 100 0 RGO, Cambridge
s 2464 384 100 0 Andrew Johnson
s 2464 2576 80 1536 $Id: cmdElevsource.sch,v 1.3 2001/09/07 22:08:49 mbec Exp $
s 2720 320 100 0 ELEV_SOURCE command
[cell use]
use hwin 952 2104 100 0 hwin#19
xform 0 1024 2144
p 1024 2128 100 1280 -1 val(in):$(car_idle)
use hwin 952 2168 100 0 hwin#16
xform 0 1024 2208
p 1024 2192 100 1280 -1 val(in):$(car_busy)
use hwin 1720 2008 100 0 hwin#67
xform 0 1792 2048
p 1792 2032 100 1280 -1 val(in):$(top)simVSM
use hwin 1696 2071 100 0 hwin#78
xform 0 1792 2112
p 1792 2096 100 1280 -1 val(in):0
use ebis 1888 2007 100 0 ebis#75
xform 0 2016 2080
p 1952 1952 100 0 1 ONAM:MCS
p 1664 1982 100 0 0 PINI:YES
p 1952 1984 100 0 1 ZNAM:PCS
p 2016 2144 100 1024 -1 name:$(top)cmd:useMcsZa
use eseqs 1144 1800 -100 0 elev_sourceseq
xform 0 1280 2048
p 736 -100 100 0 0 DLY1:0.0
p 1216 1838 100 0 0 DLY2:0.0
p 1232 2112 100 0 1 DLY3:1.0
p 736 1756 100 0 0 def(LNK1):0.0
p 736 1692 100 0 0 def(LNK2):0.0
p 1136 2302 100 0 -1 name:$(top)exec:elev_sourceSeq
p 1456 2208 75 1024 -1 pproc(LNK1):PP
p 1456 2176 75 1024 -1 pproc(LNK2):PP
p 1456 2144 75 1024 -1 pproc(LNK3):PP
use bc200tr -112 104 -100 0 frame
xform 0 1568 1408
use ecad2 344 1800 -100 0 elev_source
xform 0 480 2112
p 384 2568 100 0 0 FTVB:LONG
p 368 1790 100 0 1 SNAM:elev_sourceCAD
p 384 -1048 100 0 0 def(OUTA):0.0
p 400 2430 100 0 -1 name:$(top)elev_source
use ecars 2424 1928 -100 0 elev_sourceC
xform 0 2560 2096
p 2464 2270 100 0 -1 name:$(top)elev_sourceC
[comments]
