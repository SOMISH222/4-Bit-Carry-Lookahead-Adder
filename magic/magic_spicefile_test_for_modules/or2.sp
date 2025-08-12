* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u

* Power supply
Vdd vdd gnd DC 1.8

* Test signals for two inputs
Va or2a gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 10n)
Vb or2b gnd PULSE(0 1.8 2n 0.1n 0.1n 5n 10n)
Vc or2c gnd PULSE(0 1.8 3n 0.1n 0.1n 5n 10n)
Vd or2d gnd PULSE(0 1.8 4n 0.1n 0.1n 5n 10n)



* SPICE3 file created from or2.ext - technology: scmos

.option scale=0.09u

M1000 gnd or2b nor2out Gnd CMOSN w=20 l=2
+  ad=300 pd=150 as=120 ps=52
M1001 or2out nor2out vdd w_120_82# CMOSP w=40 l=2
+  ad=200 pd=90 as=600 ps=260
M1002 a_90_83# or2a vdd w_77_77# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1003 or2out nor2out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1004 nor2out or2a gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1005 nor2out or2b a_90_83# w_77_77# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
C0 nor2out gnd 0.55fF
C1 vdd or2out 0.45fF
C2 or2out w_120_82# 0.06fF
C3 or2b nor2out 0.06fF
C4 vdd a_90_83# 0.82fF
C5 nor2out w_77_77# 0.10fF
C6 vdd or2a 0.09fF
C7 or2b w_77_77# 0.08fF
C8 or2out gnd 0.21fF
C9 nor2out or2out 0.05fF
C10 a_90_83# nor2out 0.82fF
C11 a_90_83# w_77_77# 0.01fF
C12 vdd w_120_82# 0.09fF
C13 or2b or2a 0.23fF
C14 w_77_77# or2a 0.08fF
C15 vdd nor2out 0.02fF
C16 or2b vdd 0.00fF
C17 nor2out w_120_82# 0.06fF
C18 vdd w_77_77# 0.32fF
C19 m1_n50_36# Gnd 0.01fF 
C20 gnd Gnd 0.28fF
C21 or2out Gnd 0.07fF
C22 nor2out Gnd 0.25fF
C23 vdd Gnd 0.41fF
C24 or2b Gnd 0.10fF
C25 or2a Gnd 0.10fF
C26 w_120_82# Gnd 1.25fF
C27 w_77_77# Gnd 2.96fF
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
plot or2a or2b+2 or2out+4 


.endc

.end

