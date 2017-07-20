[schematic2]
uniq 66
[tools]
[detail]
w 2472 1771 100 0 n#65 ecalcs.present.VAL 2688 1440 2752 1440 2752 1760 2240 1760 2240 1632 2400 1632 ecalcs.present.INPA
w 548 1531 100 0 n#63 cmdPark.cmdPark#34.VAL 480 1440 544 1440 544 1632 720 1632 esubs.esubs#37.INPC
w 536 1483 100 0 n#38 cmdPark.cmdPark#34.FLNK 480 1472 640 1472 junction
w 636 1451 100 0 n#38 cmdFigure.cmdFigure#31.FLNK 480 1600 640 1600 640 1312 720 1312 esubs.esubs#37.SLNK
w 536 1731 100 0 n#38 cmdDefinition.cmdDefinition#32.FLNK 480 1728 640 1728 640 1600 junction
w 592 1667 100 0 n#54 cmdFigure.cmdFigure#31.VAL 480 1568 512 1568 512 1664 720 1664 esubs.esubs#37.INPB
w 576 1699 100 0 n#53 cmdDefinition.cmdDefinition#32.VAL 480 1696 720 1696 esubs.esubs#37.INPA
w 1464 1506 100 0 n#50 eaos.eaos#41.OUT 1424 1504 1552 1504 ecars.ecars#39.IVAL
w 1088 1570 100 0 n#49 esubs.esubs#37.VAL 1008 1504 1056 1504 1056 1568 1168 1568 eaos.eaos#41.DOL
w 1064 1538 100 0 n#48 esubs.esubs#37.FLNK 1008 1536 1168 1536 eaos.eaos#41.SLNK
s 2608 2400 80 1536 $Id: cmd.sch,v 1.4 2001/09/07 22:08:47 mbec Exp $
s 2944 200 200 0 Gemini PCS
s 2640 208 100 0 Andy Foster
s 2624 160 100 0 RGO, Cambridge
s 2864 144 100 0 File :cmd.sch
[cell use]
use ecalcs 2400 1159 100 0 present
xform 0 2544 1424
p 2496 1360 100 0 -1 CALC:(A+1)%1000
p 2416 1696 100 0 -1 DESC:Incrementing counter
p 2400 1120 100 0 1 SCAN:1 second
use cmdTcsInterface 1984 551 100 0 cmdTcsInterface#62
xform 0 2208 720
use cmdReboot 2056 2152 100 0 cmdReboot#61
xform 0 2144 2256
use cmdHealth 2056 1928 100 0 cmdHealth#60
xform 0 2144 2032
use eaos 1192 1448 100 0 eaos#41
xform 0 1296 1536
p 912 1518 100 0 0 OMSL:closed_loop
p 1216 1630 100 0 -1 name:$(top)carOut
p 1424 1504 75 768 -1 pproc(OUT):PP
use cmdGisInterface 1432 552 100 0 cmdGisInterface#57
xform 0 1632 720
use cmdMcsInterface 856 552 100 0 cmdMcsInterface#56
xform 0 1056 720
use cmdEcsInterface 280 552 100 0 cmdEcsInterface#55
xform 0 480 720
use ecars 1576 1224 100 0 ecars#39
xform 0 1712 1392
p 1632 1566 100 0 -1 name:$(top)activeC
use esubs 744 1224 100 0 esubs#37
xform 0 864 1488
p 432 1342 100 0 0 INAM:nullSub
p 800 1438 100 0 1 SNAM:carOR
p 768 1742 100 0 -1 name:$(top)carOR
use cmdElevsource 1744 2160 100 0 cmdElevsource#36
xform 0 1824 2256
use cmdMode 1736 1928 100 0 cmdMode#35
xform 0 1816 2024
use cmdPark 280 1360 100 0 cmdPark#34
xform 0 360 1456
use cmdZerodemands 1464 1928 100 0 cmdZerodemands#33
xform 0 1544 2024
use cmdDefinition 280 1616 100 0 cmdDefinition#32
xform 0 360 1712
use cmdFigure 280 1488 100 0 cmdFigure#31
xform 0 360 1584
use cmdBulktemp 1144 1928 100 0 cmdBulktemp#30
xform 0 1224 2024
use cmdReadlut 856 1928 100 0 cmdReadlut#29
xform 0 936 2024
use cmdSupports 568 1928 100 0 cmdSupports#28
xform 0 648 2024
use cmdThermal 280 1928 100 0 cmdThermal#27
xform 0 360 2024
use cmdSimulate 1448 2168 100 0 cmdSimulate#26
xform 0 1528 2264
use cmdTest 280 2168 100 0 cmdTest#25
xform 0 360 2264
use cmdDebug 1144 2168 100 0 cmdDebug#24
xform 0 1224 2264
use cmdInit 568 2168 100 0 cmdInit#21
xform 0 648 2264
use bc200tr 32 -72 -100 0 frame
xform 0 1712 1232
[comments]
