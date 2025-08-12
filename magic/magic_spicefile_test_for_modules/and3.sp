* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals for two inputs
Va and3a gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 10n)
Vb and3b gnd PULSE(0 1.8 2n 0.1n 0.1n 5n 10n)
Vc and3c gnd PULSE(0 1.8 3n 0.1n 0.1n 5n 10n)


* SPICE3 file created from and3.ext - technology: scmos

.option scale=0.09u

M1000 vdd and3c nand3out w_n28_81# CMOSP w=40 l=2
+  ad=640 pd=272 as=440 ps=182
M1001 vdd and3a nand3out w_n28_81# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1002 a_n7_11# and3b a_n15_11# Gnd CMOSN w=60 l=2
+  ad=360 pd=132 as=360 ps=132
M1003 vdd nand3out and3out w_n58_72# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1004 gnd and3c a_n7_11# Gnd CMOSN w=60 l=2
+  ad=400 pd=180 as=0 ps=0
M1005 a_n15_11# and3a nand3out Gnd CMOSN w=60 l=2
+  ad=0 pd=0 as=300 ps=130
M1006 gnd nand3out and3out Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1007 nand3out and3b vdd w_n28_81# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
C0 nand3out and3b 0.06fF
C1 vdd w_n28_81# 0.11fF
C2 nand3out w_n58_72# 0.08fF
C3 gnd a_n15_11# 0.05fF
C4 nand3out a_n15_11# 0.62fF
C5 and3out gnd 0.21fF
C6 nand3out and3out 0.05fF
C7 w_n28_81# and3a 0.08fF
C8 gnd and3c 0.02fF
C9 vdd and3a 0.14fF
C10 nand3out w_n28_81# 0.10fF
C11 and3out w_n58_72# 0.06fF
C12 nand3out vdd 1.38fF
C13 a_n7_11# gnd 0.67fF
C14 and3b and3c 0.24fF
C15 w_n28_81# and3b 0.08fF
C16 gnd and3a 0.02fF
C17 vdd and3b 0.06fF
C18 vdd w_n58_72# 0.09fF
C19 nand3out and3a 0.06fF
C20 nand3out gnd 0.11fF
C21 and3out vdd 0.45fF
C22 a_n7_11# a_n15_11# 0.62fF
C23 and3a and3b 0.24fF
C24 w_n28_81# and3c 0.08fF
C25 gnd and3b 0.02fF
C26 vdd and3c 0.06fF
C27 a_n7_11# Gnd 0.01fF
C28 a_n15_11# Gnd 0.01fF
C29 gnd Gnd 0.45fF
C30 vdd Gnd 0.22fF
C31 and3out Gnd 0.07fF
C32 nand3out Gnd 0.28fF
C33 and3c Gnd 0.13fF
C34 and3b Gnd 0.13fF
C35 and3a Gnd 0.13fF
C36 w_n28_81# Gnd 2.09fF
C37 w_n58_72# Gnd 0.14fF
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
plot and3a and3b+2 and3c+4 and3out+6


.endc

.end

