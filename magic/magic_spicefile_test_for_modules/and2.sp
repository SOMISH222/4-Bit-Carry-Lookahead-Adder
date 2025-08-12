* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals for two inputs
Va anda gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 10n)
Vb andb gnd PULSE(0 1.8 5n 0.1n 0.1n 5n 10n)

* SPICE3 file created from and2.ext - technology: scmos

.option scale=0.09u

M1000 vdd a_n47_41# and2out w_n58_72# CMOSP w=40 l=2
+  ad=440 pd=182 as=200 ps=90
M1001 gnd and2b a_n12_24# Gnd CMOSN w=40 l=2
+  ad=300 pd=140 as=240 ps=92
M1002 a_n47_41# and2b vdd w_n25_74# CMOSP w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1003 a_n12_24# and2a a_n47_41# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1004 vdd and2a a_n47_41# w_n25_74# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1005 gnd a_n47_41# and2out Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
C0 a_n12_24# a_n47_41# 0.41fF
C1 gnd and2out 0.21fF
C2 vdd and2b 0.10fF
C3 and2a and2b 0.19fF
C4 vdd a_n12_24# 0.03fF
C5 w_n25_74# a_n47_41# 0.15fF
C6 vdd a_n47_41# 1.02fF
C7 a_n47_41# and2out 0.05fF
C8 vdd w_n25_74# 0.04fF
C9 and2a a_n47_41# 0.12fF
C10 gnd a_n12_24# 0.45fF
C11 w_n58_72# a_n47_41# 0.07fF
C12 w_n25_74# and2a 0.08fF
C13 gnd a_n47_41# 0.10fF
C14 vdd and2out 0.45fF
C15 vdd and2a 0.03fF
C16 and2b a_n47_41# 0.12fF
C17 w_n58_72# vdd 0.09fF
C18 vdd gnd 0.03fF
C19 w_n58_72# and2out 0.06fF
C20 w_n25_74# and2b 0.08fF
C21 a_n12_24# Gnd 0.01fF
C22 gnd Gnd 0.38fF
C23 vdd Gnd 0.58fF
C24 and2out Gnd 0.07fF
C25 a_n47_41# Gnd 0.27fF
C26 and2b Gnd 0.17fF
C27 and2a Gnd 0.17fF
C28 w_n25_74# Gnd 1.67fF
C29 w_n58_72# Gnd 0.05fF

* Analysis commands
.tran 0.1n 20n

* Control commands
.control
set color0=white
set color1=black
set xbrushwidth=2
run

* Plot results
set curplottitle=Somish_singh_nol-2024122003-question-part-magic
plot anda andb+2 and2out+4


.endc

.end
