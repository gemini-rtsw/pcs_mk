[schematic2]
uniq 38
[tools]
[detail]
w 1784 1307 100 0 VAL ebis.ebis#37.VAL 1648 1296 1968 1296 outhier.VAL.p
w 1216 1323 100 0 SLNK inhier.SLINK.P 960 1200 1088 1200 1088 1312 1392 1312 ebis.ebis#37.SLNK
w 1238 1346 100 0 n#9 hwin.hwin#33.in 1120 1344 1392 1344 ebis.ebis#37.INP
s 2560 208 100 0 John Maclean
s 2592 144 100 0 Gemini
s 2784 208 100 0 File cmdPSU.sch
s 2784 128 100 0 One Cell PSU status
[cell use]
use ebis 1392 1239 100 0 ebis#37
xform 0 1520 1312
p 1219 1387 100 0 0 DESC:PSU: Rack $(Rack) Shuttle $(Shuttle) status
p 1440 1200 100 0 1 DTYP:XYCOM-240
p 1440 1136 100 0 1 ONAM:Fault
p 1760 1136 100 0 1 OSV:MAJOR
p 1440 1168 100 0 1 ZNAM:OK
p 1760 1168 100 0 1 ZSV:NO_ALARM
p 1504 1216 100 1024 -1 name:$(top)exec:psuRack$(Rack)Shuttle$(Shuttle)Stat
use outhier 1936 1255 100 0 VAL
xform 0 1952 1296
use hwin 928 1303 100 0 hwin#33
xform 0 1024 1344
p 1024 1344 100 2048 -1 val(in):#C0 $(Signal)
use inhier 968 1160 100 0 SLINK
xform 0 960 1200
use bc200tr -32 -72 -100 0 frame
xform 0 1648 1232
[comments]
