* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals for two inputs
Va and4a gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 10n)
Vb and4b gnd PULSE(0 1.8 2n 0.1n 0.1n 5n 10n)
Vc and4c gnd PULSE(0 1.8 3n 0.1n 0.1n 5n 10n)
Vd and4d gnd PULSE(0 1.8 4n 0.1n 0.1n 5n 10n)


* SPICE3 file created from and4.ext - technology: scmos

.option scale=0.09u

M1000 nand4out and4b vdd w_n21_80# CMOSP w=40 l=2
+  ad=640 pd=272 as=680 ps=274
M1001 a_8_n10# and4c a_0_n10# Gnd CMOSN w=80 l=2
+  ad=480 pd=172 as=480 ps=172
M1002 a_n8_n10# and4a nand4out Gnd CMOSN w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1003 gnd and4d a_8_n10# Gnd CMOSN w=80 l=2
+  ad=500 pd=220 as=0 ps=0
M1004 vdd nand4out and3out w_n58_72# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1005 vdd and4c nand4out w_n21_80# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1006 vdd and4a nand4out w_n21_80# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1007 nand4out and4d vdd w_n21_80# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1008 gnd nand4out and3out Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1009 a_0_n10# and4b a_n8_n10# Gnd CMOSN w=80 l=2
+  ad=0 pd=0 as=0 ps=0
C0 gnd a_8_n10# 0.87fF
C1 a_n8_n10# a_0_n10# 0.82fF
C2 vdd and4a 0.03fF
C3 nand4out and4c 0.10fF
C4 nand4out w_n21_80# 0.18fF
C5 nand4out w_n58_72# 0.06fF
C6 and4a and4b 0.23fF
C7 w_n21_80# and4c 0.08fF
C8 and4d vdd 0.10fF
C9 nand4out and3out 0.05fF
C10 gnd a_n8_n10# 0.04fF
C11 vdd and4b 0.10fF
C12 nand4out and4a 0.10fF
C13 and3out w_n58_72# 0.06fF
C14 nand4out gnd 0.10fF
C15 w_n21_80# and4a 0.08fF
C16 nand4out vdd 2.39fF
C17 a_0_n10# a_8_n10# 0.82fF
C18 and4d nand4out 0.10fF
C19 gnd a_0_n10# 0.04fF
C20 vdd and4c 0.10fF
C21 vdd w_n21_80# 0.15fF
C22 nand4out and4b 0.10fF
C23 and4d and4c 0.23fF
C24 and4d w_n21_80# 0.08fF
C25 vdd w_n58_72# 0.09fF
C26 and4b and4c 0.23fF
C27 nand4out a_n8_n10# 0.82fF
C28 and3out gnd 0.21fF
C29 w_n21_80# and4b 0.08fF
C30 and3out vdd 0.45fF
C31 a_8_n10# Gnd 0.01fF
C32 a_0_n10# Gnd 0.01fF
C33 a_n8_n10# Gnd 0.01fF
C34 gnd Gnd 0.53fF
C35 vdd Gnd 0.00fF
C36 and3out Gnd 0.07fF
C37 nand4out Gnd 0.33fF
C38 and4d Gnd 0.11fF
C39 and4c Gnd 0.11fF
C40 and4b Gnd 0.11fF
C41 and4a Gnd 0.11fF
C42 w_n21_80# Gnd 0.08fF
C43 w_n58_72# Gnd 0.24fF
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
plot and4a and4b+2 and4c+4 and4c+6 and3out+8


.endc

.end

