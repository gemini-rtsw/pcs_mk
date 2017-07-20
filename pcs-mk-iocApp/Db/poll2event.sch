[schematic2]
uniq 13
[tools]
[detail]
w 1762 651 100 0 FLNK eaos.eaos#61.FLNK 1408 640 2176 640 2176 352 2400 352 outhier.FLNK.p
w 1768 11 100 0 FLNK eaos.eaos#51.FLNK 1408 0 2176 0 2176 352 junction
w 808 843 100 0 VAL junction 544 768 544 832 1120 832 1120 640 1152 640 eaos.eaos#61.DOL
w 280 779 100 0 VAL junction -48 32 -48 768 656 768 ecalcs.calc3.INPA
w 208 299 100 0 VAL junction -48 288 512 288 512 32 704 32 eaos.eaos#50.DOL
w 24 -437 100 0 VAL junction 0 32 0 -448 96 -448 ecalcs.ecalcs#35.INPB
w -88 43 100 0 VAL eaos.eaos#49.VAL -128 32 0 32 0 128 96 128 ecalcs.ecalcs#34.INPB
w 1062 939 100 0 VAL junction -48 768 -48 928 2208 928 2208 288 2400 288 outhier.VAL.p
w -600 75 100 0 n#1 inhier.DOL.P -768 64 -384 64 eaos.eaos#49.DOL
w 240 395 100 0 n#2 ebos.ebos#58.FLNK -128 384 656 384 ecalcs.calc3.SLNK
w 240 363 100 0 n#3 junction -96 352 656 352 ecalcs.calc3.SDIS
w 808 203 100 0 n#3 junction 544 352 544 192 1120 192 1120 -64 1152 -64 eaos.eaos#51.SDIS
w -312 203 100 0 n#3 inhier.SDIS.P -480 192 -96 192 -96 352 -128 352 ebos.ebos#58.VAL
w 1024 619 100 0 n#4 ecalcs.calc3.FLNK 944 608 1152 608 eaos.eaos#61.SLNK
w 1024 587 100 0 n#5 ecalcs.calc3.VAL 944 576 1152 576 eaos.eaos#61.SDIS
w 520 11 100 0 n#6 ecalcs.ecalcs#34.FLNK 384 0 704 0 eaos.eaos#50.SLNK
w 984 43 100 0 n#7 eaos.eaos#50.FLNK 960 32 1056 32 1056 -32 1152 -32 eaos.eaos#51.SLNK
w 1032 11 100 0 n#8 eaos.eaos#50.VAL 960 0 1152 0 eaos.eaos#51.DOL
w -536 43 100 0 SLNK inhier.SLNK.P -640 32 -384 32 eaos.eaos#49.SLNK
w 584 -21 100 0 n#9 ecalcs.ecalcs#35.VAL 384 -608 512 -608 512 -32 704 -32 eaos.eaos#50.SDIS
w 200 267 100 0 n#10 ecalcs.ecalcs#35.FLNK 384 -576 480 -576 480 256 -32 256 -32 -224 96 -224 ecalcs.ecalcs#34.SLNK
w -8 -789 100 0 n#11 eaos.eaos#49.FLNK -128 64 -64 64 -64 -800 96 -800 ecalcs.ecalcs#35.SLNK
w 200 235 100 0 n#12 junction 448 -32 448 224 0 224 0 160 96 160 ecalcs.ecalcs#34.INPA
w 216 -341 100 0 n#12 ecalcs.ecalcs#34.VAL 384 -32 448 -32 448 -352 32 -352 32 -416 96 -416 ecalcs.ecalcs#35.INPA
s 0 528 100 0 less or equal to zero
s 0 560 100 0 and FLNK any non null trigger
s 0 496 100 0 and the whole converter is enabled again
s 0 624 100 0 and no processing is forwarded
s 656 -672 100 0 The two calc records are used to enable/disable the final trigger record
s 656 -736 100 0 switch1 is interposed before the hierachical output to allow an override control
s 656 -704 100 0 trigger is an ao in closed loop mode that will get processed depending on the calc processing (see SDIS), holding the incoming trigger value
s 656 -640 100 0 calc1 is used to keep the previous trigger level used in calc2 computation
s 656 -608 100 0 calc2 checks if the new trigger need be raised by comparing it to (A) the previous level and (B) the current level is positive
s 656 -576 100 0 trig is an ao record in closed_loop mode, to accept the trigger level input, it starts the whole processing
s 624 -528 100 0 Schematic detailed description
s 624 -288 200 0 Poll to Event converter description
s 1312 256 300 0 with Override Switch
s 1264 320 300 0 Poll to Event Converter
s -32 640 100 0 - if disabled, the whole converter is disabled
s 0 544 100 0 no processing is done for trigger
s -32 576 100 0 - when enabled, it checks for the current trigger
s -32 672 200 0 Override Description
s 656 -416 100 0 if the trigger level is higher than the previous one, FLNK is activated with VAL set to the incoming level
s 656 -448 100 0 incoming trigger with same level or lower levels will not FLNK
s 656 -384 100 0 the DOL input represent a trigger level
s 624 -320 100 0 this schemtics trims of repeated error events coming from the trig record (e.g a periodically scanned record)
s 624 -352 100 0 the behavior is as follow
s 656 -480 100 0 Note: any level bellow 0 (zero included) will be ignored ..
[cell use]
use ecalcs 656 295 100 0 calc3
xform 0 800 560
p 816 368 100 0 1 CALC:(A>0)
p 976 336 100 0 1 DISV:1
p 816 304 100 1024 -1 name:$(top)calc3
p 624 768 75 1280 -1 pproc(INPA):NPP
p 624 736 75 1280 -1 pproc(INPB):NPP
use ecalcs 96 -889 100 0 ecalcs#35
xform 0 240 -624
p 240 -848 100 0 1 CALC:(A<B)&&(B>0)
p 208 -896 100 1024 -1 name:$(top)calc2
use ecalcs 96 -313 100 0 ecalcs#34
xform 0 240 -48
p 240 -288 100 0 1 CALC:(A#B)?B:A
p 208 -320 100 1024 -1 name:$(top)calc1
use eaos 1152 -121 100 0 eaos#51
xform 0 1280 -32
p 1216 -144 100 0 1 DISV:1
p 1216 -176 100 0 1 OMSL:closed_loop
p 1264 48 100 1024 -1 name:$(top)switch1
use eaos 704 -89 100 0 eaos#50
xform 0 832 0
p 768 -144 100 0 1 DISV:0
p 768 -176 100 0 1 OMSL:closed_loop
p 848 -112 100 1024 -1 name:$(top)trigger
p 672 32 75 1280 -1 pproc(DOL):NPP
use eaos -384 -57 100 0 eaos#49
xform 0 -256 32
p -368 -96 100 0 1 OMSL:closed_loop
p -272 -64 100 1024 -1 name:$(top)trig
p -416 64 75 1280 -1 pproc(DOL):NPP
use eaos 1152 519 100 0 eaos#61
xform 0 1280 608
p 1216 496 100 0 1 DISV:0
p 1216 448 100 0 1 OMSL:closed_loop
p 1280 688 100 1024 -1 name:$(top)switch2
p 1120 640 75 1280 -1 pproc(DOL):NPP
use ebos -384 263 100 0 ebos#58
xform 0 -256 352
p -320 160 100 0 0 OMSL:supervisory
p -320 240 100 0 1 ONAM:disable
p -320 208 100 0 1 ZNAM:enable
p -272 432 100 1024 -1 name:$(top)enable
p -416 384 75 1280 -1 pproc(DOL):NPP
use inhier -496 151 100 0 SDIS
xform 0 -480 192
use inhier -784 23 100 0 DOL
xform 0 -768 64
use inhier -656 -9 100 0 SLNK
xform 0 -640 32
use outhier 2368 247 100 0 VAL
xform 0 2384 288
use outhier 2368 311 100 0 FLNK
xform 0 2384 352
[comments]
