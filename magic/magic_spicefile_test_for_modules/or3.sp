


* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals for two inputs
Va or3a gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 10n)
Vb or3b gnd PULSE(0 1.8 2n 0.1n 0.1n 5n 10n)
Vc or3c gnd PULSE(0 1.8 3n 0.1n 0.1n 5n 10n)
Vd or3d gnd PULSE(0 1.8 4n 0.1n 0.1n 5n 10n)



* SPICE3 file created from or3_new.ext - technology: scmos

.option scale=0.09u

M1000 nor3out or3a gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=102 as=320 ps=152
M1001 or3out nor3out vdd w_12_127# CMOSP w=40 l=2
+  ad=200 pd=90 as=800 ps=340
M1002 or3out nor3out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1003 nor3out or3c a_n14_134# w_n35_128# CMOSP w=120 l=2
+  ad=600 pd=250 as=720 ps=252
M1004 nor3out or3c gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1005 gnd or3b nor3out Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1006 a_n14_134# or3b a_n22_134# w_n35_128# CMOSP w=120 l=2
+  ad=0 pd=0 as=720 ps=252
M1007 a_n22_134# or3a vdd w_n35_128# CMOSP w=120 l=2
+  ad=0 pd=0 as=0 ps=0
C0 or3b vdd 0.01fF
C1 a_n14_134# nor3out 1.24fF
C2 w_n35_128# or3b 0.08fF
C3 vdd nor3out 0.02fF
C4 a_n22_134# a_n14_134# 1.24fF
C5 w_n35_128# nor3out 0.14fF
C6 or3b nor3out 0.06fF
C7 vdd a_n22_134# 1.24fF
C8 nor3out gnd 0.78fF
C9 w_12_127# or3out 0.06fF
C10 w_n35_128# a_n22_134# 0.01fF
C11 or3c vdd 0.01fF
C12 or3a vdd 0.09fF
C13 w_n35_128# or3c 0.08fF
C14 w_n35_128# or3a 0.08fF
C15 or3b or3c 0.21fF
C16 vdd or3out 0.45fF
C17 or3a or3b 0.21fF
C18 w_12_127# vdd 0.09fF
C19 or3c nor3out 0.06fF
C20 or3out gnd 0.21fF
C21 w_n35_128# a_n14_134# 0.01fF
C22 nor3out or3out 0.05fF
C23 w_12_127# nor3out 0.06fF
C24 w_n35_128# vdd 0.30fF
C25 gnd Gnd 0.25fF
C26 or3out Gnd 0.07fF
C27 nor3out Gnd 0.28fF
C28 vdd Gnd 0.67fF
C29 or3c Gnd 0.11fF
C30 or3b Gnd 0.11fF
C31 or3a Gnd 0.11fF
C32 w_12_127# Gnd 1.25fF
C33 w_n35_128# Gnd 5.30fF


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
plot or3a or3b+2 or3c+4 or3out+6 


.endc

.end

