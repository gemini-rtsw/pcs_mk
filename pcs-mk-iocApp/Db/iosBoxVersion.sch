[schematic2]
uniq 44
[tools]
[detail]
w 1208 1579 100 0 SLNK inhier.SLNK.P 1088 1568 1376 1568 eais.eais#24.SLNK
w 2020 1155 100 0 n#37 ecalcs.ecalcs#28.FLNK 2304 1808 2432 1808 2432 1408 2016 1408 2016 912 2304 912 ecalcs.ecalcs#34.SLNK
w 1860 1739 100 0 n#31 eais.eais#24.VAL 1632 1552 1856 1552 1856 1936 2016 1936 ecalcs.ecalcs#28.INPB
w 2056 1275 100 0 n#31 junction 1856 1552 1856 1264 2304 1264 ecalcs.ecalcs#34.INPB
w 2272 1299 100 0 n#35 hwin.hwin#36.in 2288 1296 2304 1296 ecalcs.ecalcs#34.INPA
w 1912 1979 100 0 n#33 hwin.hwin#32.in 1856 1968 2016 1968 ecalcs.ecalcs#28.INPA
w 1800 1595 100 0 n#29 eais.eais#24.FLNK 1632 1584 2016 1584 ecalcs.ecalcs#28.SLNK
w 1316 1651 100 0 n#26 hwin.hwin#25.in 1280 1712 1312 1712 1312 1600 1376 1600 eais.eais#24.INP
s 2768 160 100 0 RGO Cambridge
s 2768 224 100 0 John Maclean
s 1360 2000 100 0 65280 = 0xff00: mask out lower 8 bits
s 2112 1328 100 0 255 = 0xff: mask out upper byte
s 2992 240 100 0 File: iosBoxVersion
s 3008 176 100 0 Node box firmware version input
[cell use]
use hwin 1088 1671 100 0 hwin#25
xform 0 1184 1712
p 1184 1712 100 2048 -1 val(in):CAN#$(type)$(box)versionNo
use hwin 1664 1927 100 0 hwin#32
xform 0 1760 1968
p 1760 1968 100 2048 -1 val(in):65280
use hwin 2096 1255 100 0 hwin#36
xform 0 2192 1296
p 2192 1296 100 2048 -1 val(in):255
use ecalcs 2016 1495 100 0 ecalcs#28
xform 0 2160 1760
p 2192 1680 100 0 1 CALC:B/256
p 1809 1926 100 0 0 DESC:Calc Major version number
p 1728 1646 100 0 0 EGU:Major
p 1728 1633 100 0 0 def(SDIS):0.000000000000000e+00
p 2128 1488 100 1024 1 name:$(top)$(type)$(box):majorVersion
use ecalcs 2304 823 100 0 ecalcs#34
xform 0 2448 1088
p 2304 784 100 0 1 CALC:(A AND B)
p 2097 1254 100 0 0 DESC:Calc Major version number
p 2016 974 100 0 0 EGU:Major
p 2016 961 100 0 0 def(SDIS):0.000000000000000e+00
p 2416 816 100 1024 1 name:$(top)$(type)$(box):minorVersion
use eais 1376 1495 100 0 eais#24
xform 0 1504 1568
p 1165 1641 100 0 0 DESC:Version number input
p 1456 1472 100 0 1 DTYP:CANbus
p 1120 1310 100 0 0 EGU:
p 1456 1440 100 0 1 LINR:NO CONVERSION
p 1456 1408 100 0 1 PINI:NO
p 1648 1648 100 1024 1 name:$(top)$(type)$(box):versionIn
use inhier 1096 1528 100 0 SLNK
xform 0 1088 1568
use bc200tr 176 -40 -100 0 frame
xform 0 1856 1264
[comments]
