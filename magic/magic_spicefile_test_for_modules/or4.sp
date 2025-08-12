

* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals for two inputs
Va or4a gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 10n)
Vb or4b gnd PULSE(0 1.8 2n 0.1n 0.1n 5n 10n)
Vc or4c gnd PULSE(0 1.8 3n 0.1n 0.1n 5n 10n)
Vd or4d gnd PULSE(0 1.8 4n 0.1n 0.1n 5n 10n)


* SPICE3 file created from or4.ext - technology: scmos

.option scale=0.09u

M1000 a_n124_180# or4c a_n132_180# w_n153_174# CMOSP w=160 l=2
+  ad=960 pd=332 as=960 ps=332
M1001 or4out nor4out vdd w_n92_170# CMOSP w=40 l=2
+  ad=200 pd=90 as=1000 ps=420
M1002 gnd or4d nor4out Gnd CMOSN w=20 l=2
+  ad=420 pd=202 as=240 ps=104
M1003 a_n132_180# or4b a_n140_180# w_n153_174# CMOSP w=160 l=2
+  ad=0 pd=0 as=960 ps=332
M1004 nor4out or4c gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1005 a_n140_180# or4a vdd w_n153_174# CMOSP w=160 l=2
+  ad=0 pd=0 as=0 ps=0
M1006 or4out nor4out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1007 gnd or4b nor4out Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1008 nor4out or4a gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1009 nor4out or4d a_n124_180# w_n153_174# CMOSP w=160 l=2
+  ad=800 pd=330 as=0 ps=0
C0 or4a vdd 0.01fF
C1 w_n153_174# a_n132_180# 0.01fF
C2 a_n140_180# a_n132_180# 1.65fF
C3 or4d nor4out 0.06fF
C4 nor4out gnd 1.03fF
C5 w_n153_174# vdd 0.39fF
C6 vdd a_n140_180# 1.65fF
C7 or4b nor4out 0.06fF
C8 w_n153_174# or4c 0.08fF
C9 or4d vdd 0.01fF
C10 w_n92_170# nor4out 0.06fF
C11 w_n153_174# or4a 0.08fF
C12 or4b vdd 0.01fF
C13 or4c or4d 0.21fF
C14 w_n153_174# a_n124_180# 0.01fF
C15 vdd nor4out 0.02fF
C16 or4out gnd 0.21fF
C17 w_n153_174# a_n140_180# 0.01fF
C18 w_n92_170# vdd 0.12fF
C19 or4b or4c 0.21fF
C20 or4c nor4out 0.06fF
C21 nor4out or4out 0.05fF
C22 or4a or4b 0.21fF
C23 w_n153_174# or4d 0.08fF
C24 w_n92_170# or4out 0.06fF
C25 a_n124_180# nor4out 1.65fF
C26 w_n153_174# or4b 0.08fF
C27 or4c vdd 0.01fF
C28 w_n153_174# nor4out 0.18fF
C29 vdd or4out 0.45fF
C30 a_n132_180# a_n124_180# 1.65fF
C31 gnd Gnd 0.32fF
C32 or4out Gnd 0.07fF
C33 nor4out Gnd 0.30fF
C34 vdd Gnd 1.86fF
C35 or4d Gnd 0.10fF
C36 or4c Gnd 0.10fF
C37 or4b Gnd 0.10fF
C38 or4a Gnd 0.10fF
C39 w_n92_170# Gnd 0.02fF
C40 w_n153_174# Gnd 8.29fF



* Analysis commands

.tran 0.1n 20n

* Control commands
.control
set color0=white
set color1=black
set xbrushwidth=2
run

* Plot result
set curplottitle=Somish_singh_nol-2024122003-question-part-magic
plot or4a or4b+2 or4c+4 or4d+6 or4out+8 


.endc

.end


