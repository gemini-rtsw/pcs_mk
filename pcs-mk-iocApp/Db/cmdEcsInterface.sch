[schematic2]
uniq 3
[tools]
[detail]
w 958 930 100 0 n#2 hwin.hwin#1.in 864 928 1088 928 eaos.eaos#0.DOL
s 1664 272 100 0 John Maclean
s 1664 208 100 0 RGO Cambridge
s 1888 272 100 0 File cmdEcsInterface
s 1888 208 100 0 Encloseure Control/PCS interface
[cell use]
use hwin 696 888 100 0 hwin#1
xform 0 768 928
p 675 920 100 0 -1 val(in):5
use eaos 1112 808 100 0 eaos#0
xform 0 1216 896
p 1056 1006 100 0 1 name:$(top)chillerSetPoint
p 1152 798 100 0 1 DESC:TMS Chiller set point
p 1152 766 100 0 1 EGU:Deg C
p 1152 734 100 0 1 PREC:3
p 1152 702 100 0 1 OMSL:closed_loop
p 1152 638 100 0 1 LOPR:-25
p 1152 670 100 0 1 HOPR:25
use bb200tr -128 -8 -100 0 frame
xform 0 1152 816
[comments]
