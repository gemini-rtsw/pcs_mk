[schematic2]
uniq 6
[tools]
[detail]
w 7424 6274 100 0 n#1 eaos.eaos#47.OUT 7408 6272 7488 6272 hwout.hwout#45.outp
w 7080 6274 100 0 n#2 hwin.hwin#43.in 7056 6272 7152 6272 eaos.eaos#47.SDIS
w 7576 6923 100 0 LOAD eais.eais#25.VAL 7552 6912 7648 6912 7648 6976 7744 6976 eaos.eaos#36.DOL
w 8008 6915 100 0 n#3 hwout.hwout#39.outp 8064 6912 8000 6912 eaos.eaos#36.OUT
w 7624 6955 100 0 n#4 eais.eais#25.FLNK 7552 6944 7744 6944 eaos.eaos#36.SLNK
w 7224 6963 100 0 n#5 hwin.hwin#29.in 7200 6960 7296 6960 eais.eais#25.INP
s 8480 5664 100 0 RGO, Cambridge
s 8480 5728 100 0 Andrew Johnson
s 8704 5664 100 0 Axial Node Hydraulic I/O
s 8704 5728 100 0 iosAxHydIo.sch
s 7008 7168 200 0 Hydraulic Load Cell input
[cell use]
use bc200tr 5888 5448 -100 0 frame
xform 0 7568 6752
use eaos 7176 6216 100 0 eaos#47
xform 0 7280 6304
p 7216 6190 100 0 1 DISV:0
p 7216 6158 100 0 1 SCAN:1 second
p 7120 6382 100 0 1 name:$(top)$(type)$(box):HydLcSimProc
use eaos 7744 6855 100 0 eaos#36
xform 0 7872 6944
p 7524 7130 100 0 0 DESC:Put LC reading into array
p 7872 6736 100 0 1 DRVH:2480
p 7744 6736 100 0 1 DRVL:-2480
p 7744 6832 80 0 1 DTYP:Global Variable
p 7744 6800 100 0 1 EGU:N
p 7872 6704 100 0 1 EGUF:2480
p 7744 6704 100 0 1 EGUL:-2480
p 7872 6768 100 0 1 HOPR:2000
p 7744 6768 100 0 1 LOPR:-10
p 7872 6800 100 0 1 OMSL:closed_loop
p 7872 6800 100 0 0 PREC:2
p 7872 7024 100 256 -1 name:$(top)ios:HydLoadCell$(box)
use hwout 8064 6871 100 0 hwout#39
xform 0 8160 6912
p 8128 6944 100 0 -1 val(outp):@*pAxHydLoadCells[$(box)]
use hwout 7512 6232 100 0 hwout#45
xform 0 7584 6272
p 7584 6302 100 0 -1 val(outp):$(top)$(type)$(box):HydLoadCell.PROC
use hwin 7008 6919 -100 0 hwin#29
xform 0 7104 6960
p 7114 7031 100 512 -1 val(in):CAN#$(type)$(box)HydLoadCell
use hwin 6888 6232 100 0 hwin#43
xform 0 6960 6272
p 6864 6302 100 0 -1 val(in):$(top)simFull
use eais 7104 6519 -100 0 eais#25
xform 0 7424 6928
p 7216 7216 100 0 0 DESC:Hydraulic load-cell, box $(box)
p 7296 6832 100 0 1 DTYP:CANbus
p 7296 6736 100 0 1 EGU:N
p 7440 6768 100 0 1 EGUF:2480
p 7296 6768 100 0 1 EGUL:-2480
p 7456 6576 100 0 1 HHSV:MAJOR
p 7296 6576 100 0 1 HIGH:2000
p 7744 6672 100 0 1 HIHI:2430
p 7440 6800 100 0 1 HOPR:2400
p 7440 6672 100 0 1 HSV:MINOR
p 7296 6800 100 0 1 LOPR:0
p 7296 6704 100 0 1 LOW:0
p 7296 6672 100 0 1 LSV:MINOR
p 7440 6736 100 0 1 PREC:2
p 7440 6832 100 0 1 SCAN:I/O Intr
p 7296 6640 75 0 1 SIML:$(top)simFull .NPP .NMS
p 7296 6608 75 0 1 SIOL:$(top)pss:simAxialLoad .NPP .NMS
p 7408 6926 100 0 -1 Type:ai
p 7296 6992 100 0 -1 name:$(top)$(type)$(box):HydLoadCell
p 7104 6960 75 1280 0 palrm(INP):NMS
p 7072 6960 75 1280 0 pproc(INP):NPP
[comments]
