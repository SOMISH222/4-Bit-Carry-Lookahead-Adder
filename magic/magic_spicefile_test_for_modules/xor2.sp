

* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals for two inputs
Va xor2a gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 10n)
Vb xor2b gnd PULSE(0 1.8 2n 0.1n 0.1n 5n 10n)



* SPICE3 file created from project2_xor2.ext - technology: scmos

.option scale=0.09u

M1000 a_157_n20# xor2a project1_nor2_0/a_13_6# project1_nor2_0/w_0_0# cmosp w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1001 project1_nor2_0/a_13_6# xor2b vdd project1_nor2_0/w_0_0# cmosp w=80 l=2
+  ad=0 pd=0 as=1240 ps=522
M1002 gnd xor2a a_157_n20# Gnd cmosn w=20 l=2
+  ad=700 pd=340 as=120 ps=52
M1003 a_157_n20# xor2b gnd Gnd cmosn w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1004 a_157_n28# m1_64_n45# vdd project1_inverter_0/w_38_n15# cmosp w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1005 a_157_n28# m1_64_n45# gnd Gnd cmosn w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1006 m1_64_n45# xor2a vdd project1_nand2_0/w_0_0# cmosp w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1007 gnd xor2a project1_nand2_0/a_13_n50# Gnd cmosn w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1008 vdd xor2b m1_64_n45# project1_nand2_0/w_0_0# cmosp w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1009 project1_nand2_0/a_13_n50# xor2b m1_64_n45# Gnd cmosn w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1010 a_170_n25# a_157_n28# vdd w_164_n38# cmosp w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1011 gnd a_157_n20# xor2out Gnd cmosn w=20 l=2
+  ad=0 pd=0 as=120 ps=52
M1012 xor2out a_157_n20# a_170_n25# w_164_n38# cmosp w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1013 xor2out a_157_n28# gnd Gnd cmosn w=20 l=2
+  ad=0 pd=0 as=0 ps=0
C0 project1_nor2_0/a_13_6# a_157_n20# 0.82fF
C1 a_157_n20# w_164_n38# 0.08fF
C2 a_157_n28# a_157_n20# 0.23fF
C3 a_157_n20# xor2out 0.06fF
C4 xor2b project1_nor2_0/w_0_0# 0.08fF
C5 gnd project1_nand2_0/w_0_0# 0.24fF
C6 gnd project1_nand2_0/a_13_n50# 0.41fF
C7 a_157_n28# gnd 0.21fF
C8 gnd m1_64_n45# 0.24fF
C9 gnd xor2out 0.48fF
C10 xor2a project1_nor2_0/w_0_0# 0.08fF
C11 gnd vdd 0.28fF
C12 project1_nor2_0/w_0_0# project1_nor2_0/a_13_6# 0.01fF
C13 xor2b xor2a 0.96fF
C14 project1_nor2_0/w_0_0# vdd 0.12fF
C15 xor2b project1_nand2_0/w_0_0# 0.08fF
C16 a_170_n25# w_164_n38# 0.01fF
C17 xor2b m1_64_n45# 0.12fF
C18 gnd a_157_n20# 1.02fF
C19 a_170_n25# xor2out 0.82fF
C20 xor2a project1_nand2_0/w_0_0# 0.08fF
C21 vdd a_170_n25# 0.82fF
C22 xor2a m1_64_n45# 0.12fF
C23 xor2a vdd 0.06fF
C24 project1_nor2_0/w_0_0# a_157_n20# 0.10fF
C25 a_157_n28# w_164_n38# 0.08fF
C26 project1_nand2_0/w_0_0# m1_64_n45# 0.15fF
C27 xor2out w_164_n38# 0.10fF
C28 project1_nor2_0/a_13_6# vdd 0.82fF
C29 m1_64_n45# project1_nand2_0/a_13_n50# 0.41fF
C30 a_157_n28# m1_64_n45# 0.05fF
C31 a_157_n28# project1_inverter_0/w_38_n15# 0.06fF
C32 project1_inverter_0/w_38_n15# m1_64_n45# 0.06fF
C33 vdd w_164_n38# 0.11fF
C34 project1_nand2_0/w_0_0# vdd 0.02fF
C35 vdd project1_nand2_0/a_13_n50# 0.03fF
C36 a_157_n28# vdd 0.57fF
C37 m1_64_n45# vdd 1.04fF
C38 project1_inverter_0/w_38_n15# vdd 0.11fF
C39 xor2a a_157_n20# 0.06fF
C40 vdd Gnd 1.01fF
C41 xor2out Gnd 0.09fF
C42 w_164_n38# Gnd 2.96fF
C43 project1_nand2_0/a_13_n50# Gnd 0.01fF
C44 m1_64_n45# Gnd 0.28fF
C45 project1_nand2_0/w_0_0# Gnd 1.67fF
C46 gnd Gnd 2.95fF
C47 a_157_n28# Gnd 0.69fF
C48 project1_inverter_0/w_38_n15# Gnd 1.25fF
C49 a_157_n20# Gnd 0.54fF
C50 xor2a Gnd 0.43fF
C51 xor2b Gnd 0.61fF
C52 project1_nor2_0/w_0_0# Gnd 2.96fF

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
plot xor2a xor2b+2  xor2out+4 


.endc

.end



