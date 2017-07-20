[schematic2]
uniq 13
[tools]
[detail]
w 2467 2435 100 0 n#1 hwout.hwout#75.outp 2464 2432 2464 2432 eaos.eaos#39.OUT
w 2467 2115 100 0 n#2 hwout.hwout#77.outp 2464 2112 2464 2112 eaos.eaos#45.OUT
w 2467 1795 100 0 n#3 hwout.hwout#79.outp 2464 1792 2464 1792 eaos.eaos#56.OUT
w 2467 1475 100 0 n#4 hwout.hwout#81.outp 2464 1472 2464 1472 eaos.eaos#57.OUT
w 2467 1155 100 0 n#5 hwout.hwout#83.outp 2464 1152 2464 1152 eaos.eaos#63.OUT
w 2467 835 100 0 n#6 hwout.hwout#85.outp 2464 832 2464 832 eaos.eaos#74.OUT
w 3395 2435 100 0 n#7 hwout.hwout#87.outp 3392 2432 3392 2432 eaos.eaos#42.OUT
w 3395 2115 100 0 n#8 hwout.hwout#89.outp 3392 2112 3392 2112 eaos.eaos#48.OUT
w 3395 1795 100 0 n#9 hwout.hwout#91.outp 3392 1792 3392 1792 eaos.eaos#53.OUT
w 3395 1475 100 0 n#10 hwout.hwout#93.outp 3392 1472 3392 1472 eaos.eaos#60.OUT
w 3395 1155 100 0 n#11 hwout.hwout#95.outp 3392 1152 3392 1152 eaos.eaos#66.OUT
w 3410 842 -100 0 n#12 hwout.hwout#97.outp 3400 832 3400 832 eaos.eaos#71.OUT
s 4432 480 100 0 DEFINITION command parameters
s 4432 544 100 0 cmdDefnParams.sch
s 4208 528 100 0 John Maclean
s 4208 640 100 0 are set by a pvload file.
s 4208 672 100 0 All initial values for these parameters
s 4208 480 100 0 RGO Cambridge
[cell use]
use bc200tr 1616 264 -100 0 frame
xform 0 3296 1568
use eaos 2208 775 100 0 eaos#74
xform 0 2336 864
p 1988 1050 100 0 0 DESC:Z Displacement Minimum limit
p 2176 752 100 0 1 DTYP:Global Variable
p 2176 720 100 0 1 EGU:mrads
p 2400 720 100 0 1 PREC:3
p 1968 560 100 0 0 def(SDIS):0.000000000000000e+00
p 2336 948 100 1024 -1 name:$(top)cmdDefn:zDspMin
use eaos 3136 775 100 0 eaos#71
xform 0 3264 864
p 2916 1050 100 0 0 DESC:Z Displacement Maximum limit
p 3104 752 100 0 1 DTYP:Global Variable
p 3104 720 100 0 1 EGU:mrads
p 3328 720 100 0 1 PREC:3
p 2896 560 100 0 0 def(SDIS):0.000000000000000e+00
p 3264 948 100 1024 -1 name:$(top)cmdDefn:zDspMax
use eaos 3136 1095 100 0 eaos#66
xform 0 3264 1184
p 2916 1370 100 0 0 DESC:Y Displacement Maximum limit
p 3104 1072 100 0 1 DTYP:Global Variable
p 3104 1040 100 0 1 EGU:mrads
p 3328 1040 100 0 1 PREC:3
p 2896 880 100 0 0 def(SDIS):0.000000000000000e+00
p 3264 1268 100 1024 -1 name:$(top)cmdDefn:yDspMax
use eaos 2208 1095 100 0 eaos#63
xform 0 2336 1184
p 1988 1370 100 0 0 DESC:Y Displacement Minimum limit
p 2176 1072 100 0 1 DTYP:Global Variable
p 2176 1040 100 0 1 EGU:mrads
p 2400 1040 100 0 1 PREC:3
p 1968 880 100 0 0 def(SDIS):0.000000000000000e+00
p 2336 1268 100 1024 -1 name:$(top)cmdDefn:yDspMin
use eaos 3136 1415 100 0 eaos#60
xform 0 3264 1504
p 2916 1690 100 0 0 DESC:X Displacement Maximum limit
p 3104 1392 100 0 1 DTYP:Global Variable
p 3104 1360 100 0 1 EGU:mrads
p 3328 1360 100 0 1 PREC:3
p 2896 1200 100 0 0 def(SDIS):0.000000000000000e+00
p 3264 1588 100 1024 -1 name:$(top)cmdDefn:xDspMax
use eaos 2208 1415 100 0 eaos#57
xform 0 2336 1504
p 1988 1690 100 0 0 DESC:X Displacement Minimum limit
p 2176 1392 100 0 1 DTYP:Global Variable
p 2176 1360 100 0 1 EGU:mrads
p 2400 1360 100 0 1 PREC:3
p 1968 1200 100 0 0 def(SDIS):0.000000000000000e+00
p 2336 1588 100 1024 -1 name:$(top)cmdDefn:xDspMin
use eaos 2208 1735 100 0 eaos#56
xform 0 2336 1824
p 1988 2010 100 0 0 DESC:Z Rotation Minimum limit
p 2176 1712 100 0 1 DTYP:Global Variable
p 2176 1680 100 0 1 EGU:mrads
p 2400 1680 100 0 1 PREC:3
p 1968 1520 100 0 0 def(SDIS):0.000000000000000e+00
p 2336 1908 100 1024 -1 name:$(top)cmdDefn:zRotMin
use eaos 3136 1735 100 0 eaos#53
xform 0 3264 1824
p 2916 2010 100 0 0 DESC:Z Rotation Maximum limit
p 3104 1712 100 0 1 DTYP:Global Variable
p 3104 1680 100 0 1 EGU:mrads
p 3328 1680 100 0 1 PREC:3
p 2896 1520 100 0 0 def(SDIS):0.000000000000000e+00
p 3264 1908 100 1024 -1 name:$(top)cmdDefn:zRotMax
use eaos 3136 2055 100 0 eaos#48
xform 0 3264 2144
p 2916 2330 100 0 0 DESC:Y Rotation Maximum limit
p 3104 2032 100 0 1 DTYP:Global Variable
p 3104 2000 100 0 1 EGU:mrads
p 3328 2000 100 0 1 PREC:3
p 2896 1840 100 0 0 def(SDIS):0.000000000000000e+00
p 3264 2228 100 1024 -1 name:$(top)cmdDefn:yRotMax
use eaos 2208 2055 100 0 eaos#45
xform 0 2336 2144
p 1988 2330 100 0 0 DESC:Y Rotation Minimum limit
p 2176 2032 100 0 1 DTYP:Global Variable
p 2176 2000 100 0 1 EGU:mrads
p 2400 2000 100 0 1 PREC:3
p 1968 1840 100 0 0 def(SDIS):0.000000000000000e+00
p 2336 2228 100 1024 -1 name:$(top)cmdDefn:yRotMin
use eaos 3136 2375 100 0 eaos#42
xform 0 3264 2464
p 2916 2650 100 0 0 DESC:X Rotation Maximum limit
p 3104 2352 100 0 1 DTYP:Global Variable
p 3104 2320 100 0 1 EGU:mrads
p 3328 2320 100 0 1 PREC:3
p 2896 2160 100 0 0 def(SDIS):0.000000000000000e+00
p 3264 2548 100 1024 -1 name:$(top)cmdDefn:xRotMax
use eaos 2208 2375 100 0 eaos#39
xform 0 2336 2464
p 1988 2650 100 0 0 DESC:X Rotation Minimum limit
p 2176 2352 100 0 1 DTYP:Global Variable
p 2176 2320 100 0 1 EGU:mrads
p 2400 2320 100 0 1 PREC:3
p 1968 2160 100 0 0 def(SDIS):0.000000000000000e+00
p 2336 2548 100 1024 -1 name:$(top)cmdDefn:xRotMin
use hwout 2464 2416 100 0 hwout#75
xform 0 2560 2432
p 2560 2423 100 0 -1 val(outp):@xRotMin
use hwout 2464 2096 100 0 hwout#77
xform 0 2560 2112
p 2560 2103 100 0 -1 val(outp):@yRotMin
use hwout 2464 1776 100 0 hwout#79
xform 0 2560 1792
p 2560 1783 100 0 -1 val(outp):@zRotMin
use hwout 2464 1456 100 0 hwout#81
xform 0 2560 1472
p 2560 1463 100 0 -1 val(outp):@xDspMin
use hwout 2464 1136 100 0 hwout#83
xform 0 2560 1152
p 2560 1143 100 0 -1 val(outp):@yDspMin
use hwout 2464 816 100 0 hwout#85
xform 0 2560 832
p 2560 823 100 0 -1 val(outp):@zDspMin
use hwout 3392 2416 100 0 hwout#87
xform 0 3488 2432
p 3488 2423 100 0 -1 val(outp):@xRotMax
use hwout 3392 2096 100 0 hwout#89
xform 0 3488 2112
p 3488 2103 100 0 -1 val(outp):@yRotMax
use hwout 3392 1776 100 0 hwout#91
xform 0 3488 1792
p 3488 1783 100 0 -1 val(outp):@zRotMax
use hwout 3392 1456 100 0 hwout#93
xform 0 3488 1472
p 3488 1463 100 0 -1 val(outp):@xDspMax
use hwout 3392 1136 100 0 hwout#95
xform 0 3488 1152
p 3488 1143 100 0 -1 val(outp):@yDspMax
use hwout 3400 816 100 0 hwout#97
xform 0 3496 832
p 3496 823 100 0 -1 val(outp):@zDspMax
[comments]
