
* Test circuit for flipflop
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals 
Vclk ffclk gnd PULSE(0 1.8 3n 0.1n 0.1n 2n 4n)
Vb ffd gnd PULSE(0 1.8 2n 0.1n 0.1n 5n 10n)


* SPICE3 file created from project_dflipflop.ext - technology: scmos

.option scale=0.09u

M1000 ffq a_106_36# vdd project1_inverter_0/w_38_n15# cmosp w=40 l=2
+  ad=200 pd=90 as=1250 ps=540
M1001 ffq a_106_36# gnd Gnd cmosn w=20 l=2
+  ad=100 pd=50 as=600 ps=280
M1002 a_6_n29# ffclk a_13_6# w_0_0# cmosp w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1003 vdd ffclk a_59_6# w_46_0# cmosp w=80 l=2
+  ad=0 pd=0 as=480 ps=172
M1004 a_106_n19# a_52_n52# gnd Gnd cmosn w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1005 gnd ffd a_6_n29# Gnd cmosn w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1006 a_13_6# ffd vdd w_0_0# cmosp w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1007 a_106_36# ffclk a_106_n19# Gnd cmosn w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1008 a_106_36# a_52_n52# vdd w_93_30# cmosp w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1009 a_59_n52# a_6_n29# a_52_n52# Gnd cmosn w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1010 a_59_6# a_6_n29# a_52_n52# w_46_0# cmosp w=80 l=2
+  ad=0 pd=0 as=400 ps=170
M1011 gnd ffclk a_59_n52# Gnd cmosn w=40 l=2
+  ad=0 pd=0 as=0 ps=0
C0 w_46_0# ffclk 0.08fF
C1 gnd a_59_n52# 0.41fF
C2 project1_inverter_0/w_38_n15# vdd 0.11fF
C3 vdd w_93_30# 0.16fF
C4 a_59_6# w_46_0# 0.01fF
C5 a_106_36# ffclk 0.06fF
C6 ffq a_106_36# 0.05fF
C7 a_59_n52# a_52_n52# 0.47fF
C8 gnd a_6_n29# 0.26fF
C9 vdd a_52_n52# 0.16fF
C10 ffd ffclk 0.17fF
C11 w_0_0# ffclk 0.08fF
C12 vdd ffclk 0.02fF
C13 vdd w_46_0# 0.25fF
C14 vdd ffq 0.45fF
C15 vdd a_59_6# 0.82fF
C16 a_106_36# a_106_n19# 0.41fF
C17 a_6_n29# a_52_n52# 0.09fF
C18 w_0_0# a_13_6# 0.01fF
C19 vdd a_106_36# 0.54fF
C20 a_6_n29# ffclk 0.40fF
C21 a_52_n52# w_93_30# 0.08fF
C22 vdd a_13_6# 0.82fF
C23 gnd a_52_n52# 0.05fF
C24 a_6_n29# w_46_0# 0.08fF
C25 w_93_30# ffclk 0.36fF
C26 w_0_0# ffd 0.08fF
C27 project1_inverter_0/w_38_n15# ffq 0.06fF
C28 vdd ffd 0.01fF
C29 vdd w_0_0# 0.25fF
C30 ffq gnd 0.21fF
C31 a_6_n29# a_13_6# 0.82fF
C32 project1_inverter_0/w_38_n15# a_106_36# 0.06fF
C33 a_106_36# w_93_30# 0.07fF
C34 gnd a_106_36# 0.08fF
C35 a_52_n52# ffclk 0.61fF
C36 a_6_n29# ffd 0.06fF
C37 a_52_n52# w_46_0# 0.10fF
C38 w_0_0# a_6_n29# 0.10fF
C39 gnd a_106_n19# 0.44fF
C40 a_59_6# a_52_n52# 0.82fF
C41 vdd a_6_n29# 0.09fF
C42 a_106_n19# Gnd 0.01fF
C43 a_59_n52# Gnd 0.01fF
C44 a_52_n52# Gnd 0.77fF
C45 a_6_n29# Gnd 0.72fF
C46 ffclk Gnd 0.82fF
C47 ffd Gnd 0.17fF
C48 w_93_30# Gnd 1.49fF
C49 w_46_0# Gnd 2.96fF
C50 w_0_0# Gnd 2.96fF
C51 gnd Gnd 0.94fF
C52 ffq Gnd 0.08fF
C53 vdd Gnd 0.99fF
C54 a_106_36# Gnd 0.26fF
C55 project1_inverter_0/w_38_n15# Gnd 1.25fF

* Analysis commands

.tran 0.1n 20n

.measure tran delay_dff_clk_to_q_10s
+TRIG v(ffclk) VAL=0.9 RISE=3
+TARG v(ffq) VAL=0.9 fall=1

.measure tran delay_dff_clk_to_q_01
+TRIG v(ffclk) VAL=0.9 RISE=1
+TARG v(ffq) VAL=0.9 rise=1



* Control commands
.control
set color0=white
set color1=black
set xbrushwidth=2
run

* Plot result
set curplottitle=Somish_singh_nol-2024122003-question-part-magic
plot ffd ffclk+2 ffq+4 


.endc

.end

