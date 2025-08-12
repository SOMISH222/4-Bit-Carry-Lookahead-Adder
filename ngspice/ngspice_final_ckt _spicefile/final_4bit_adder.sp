.TITLE d flip flop
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u
.param W2 = {1.8u}
.param W1 = {2*W2}

.param c0=0
* Power supply
Vdd vdd gnd DC 1.8

* Clock signal
Vclk clk gnd PULSE (0 1.8 2ns 0ns 0ns 3ns 6ns)

* Input Signals (a3a2a1a0 = 1101 && b3b2b1b0 = 1111 expected output ===>  c4 = 1 s3s2s1s0 = 1100)
* Input Signals for A = 1111 and B = 1101
Va0 a0_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns)  // A0 = 1
Va1 a1_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns)  // A1 = 1
Va2 a2_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // A2 = 1
Va3 a3_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // A3 = 1

Vb0 b0_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns)  // B0 = 1
Vb1 b1_in gnd 0v  //B1 = 0
Vb2 b2_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // B2 = 1
Vb3 b3_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // B3 = 1


************************************************************ Gates  ********************************************************************

* Define inverter subcircuit
.subckt inv op ip vdd gnd k=1
MP1 op ip vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MN1 op ip gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
.ends inv


* 2-input AND subcircuit
.subckt and2 out a b vdd gnd k=1
* PMOS transistors in parallel
MP1 out1 a vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MP2 out1 b vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
* NMOS transistors in series
MN1 out1 a n1 gnd CMOSN W={W2*2} L={2*LAMBDA} AS={5*W2*2*LAMBDA} PS={10*LAMBDA+2*2*W2} AD={5*W2*2*LAMBDA} PD={10*LAMBDA+2*2*W2}
MN2 n1 b gnd gnd CMOSN W={W2*2} L={2*LAMBDA} AS={5*W2*2*LAMBDA} PS={10*LAMBDA+2*2*W2} AD={5*W2*2*LAMBDA} PD={10*LAMBDA+2*2*W2}
x1 out out1 vdd gnd inv k=1
.ends and2


* 3-input AND subcircuit
.subckt and3 out a b c vdd gnd k=1
* PMOS transistors in parallel
MP1 out1 a vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MP2 out1 b vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MP3 out1 c vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
* NMOS transistors in series
MN1 out1 a n1 gnd CMOSN W={W2*3} L={2*LAMBDA} AS={5*W2*3*LAMBDA} PS={10*LAMBDA+2*3*W2} AD={5*W2*3*LAMBDA} PD={10*LAMBDA+2*3*W2}
MN2 n1 b n2 gnd CMOSN W={W2*3} L={2*LAMBDA} AS={5*W2*3*LAMBDA} PS={10*LAMBDA+2*3*W2} AD={5*W2*3*LAMBDA} PD={10*LAMBDA+2*3*W2}
MN3 n2 c gnd gnd CMOSN W={W2*3} L={2*LAMBDA} AS={5*W2*3*LAMBDA} PS={10*LAMBDA+2*3*W2} AD={5*W2*3*LAMBDA} PD={10*LAMBDA+2*3*W2}
x1 out out1 vdd gnd inv k=1
.ends and3

* 4-input AND subcircuit
.subckt and4 out a b c d vdd gnd k=1
* PMOS transistors in parallel
MP1 out1 a vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MP2 out1 b vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MP3 out1 c vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MP4 out1 d vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
* NMOS transistors in series
MN1 out1 a n1 gnd CMOSN W={W2*4} L={2*LAMBDA} AS={5*W2*4*LAMBDA} PS={10*LAMBDA+2*4*W2} AD={5*W2*4*LAMBDA} PD={10*LAMBDA+2*4*W2}
MN2 n1 b n2 gnd CMOSN W={W2*4} L={2*LAMBDA} AS={5*W2*4*LAMBDA} PS={10*LAMBDA+2*4*W2} AD={5*W2*4*LAMBDA} PD={10*LAMBDA+2*4*W2}
MN3 n2 c n3 gnd CMOSN W={W2*4} L={2*LAMBDA} AS={5*W2*4*LAMBDA} PS={10*LAMBDA+2*4*W2} AD={5*W2*4*LAMBDA} PD={10*LAMBDA+2*4*W2}
MN4 n3 d gnd gnd CMOSN W={W2*4} L={2*LAMBDA} AS={5*W2*4*LAMBDA} PS={10*LAMBDA+2*4*W2} AD={5*W2*4*LAMBDA} PD={10*LAMBDA+2*4*W2}
x1 out out1 vdd gnd inv k=1
.ends and4




* Define 2-input OR subcircuit
.subckt or2 out a b vdd gnd k=1
* PMOS transistors in series
MP1 n1 a vdd vdd CMOSP W={W1*2} L={2*LAMBDA} AS={5*W1*2*LAMBDA} PS={10*LAMBDA+2*W1*2} AD={5*W1*2*LAMBDA} PD={10*LAMBDA+2*W1*2}
MP2 out1 b n1 vdd CMOSP W={W1*2} L={2*LAMBDA} AS={5*W1*2*LAMBDA} PS={10*LAMBDA+2*W1*2} AD={5*W1*2*LAMBDA} PD={10*LAMBDA+2*W1*2}
* NMOS transistors in parallel
MN1 out1 a gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
MN2 out1 b gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
x1 out out1 vdd gnd inv k=1
.ends or2



* 3-input OR subcircuit
.subckt or3 out a b c vdd gnd k=1
* PMOS transistors in series
MP1 n1 a vdd vdd CMOSP W={W1*3} L={2*LAMBDA} AS={5*W1*3*LAMBDA} PS={10*LAMBDA+2*W1*3} AD={5*W1*3*LAMBDA} PD={10*LAMBDA+2*W1*3}
MP2 n2 b n1 vdd CMOSP W={W1*3} L={2*LAMBDA} AS={5*W1*3*LAMBDA} PS={10*LAMBDA+2*W1*3} AD={5*W1*3*LAMBDA} PD={10*LAMBDA+2*W1*3}
MP3 out1 c n2 vdd CMOSP W={W1*3} L={2*LAMBDA} AS={5*W1*3*LAMBDA} PS={10*LAMBDA+2*W1*3} AD={5*W1*3*LAMBDA} PD={10*LAMBDA+2*W1*3}
* NMOS transistors in parallel
MN1 out1 a gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
MN2 out1 b gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
MN3 out1 c gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
x1 out out1 vdd gnd inv k=1
.ends or3



* 4-input OR subcircuit
.subckt or4 out a b c d vdd gnd k=1
* PMOS transistors in series
MP1 n1 a vdd vdd CMOSP W={W1*4} L={2*LAMBDA} AS={5*W1*4*LAMBDA} PS={10*LAMBDA+2*W1*4} AD={5*W1*4*LAMBDA} PD={10*LAMBDA+2*W1*4}
MP2 n2 b n1 vdd CMOSP W={W1*4} L={2*LAMBDA} AS={5*W1*4*LAMBDA} PS={10*LAMBDA+2*W1*4} AD={5*W1*4*LAMBDA} PD={10*LAMBDA+2*W1*4}
MP3 n3 c n2 vdd CMOSP W={W1*4} L={2*LAMBDA} AS={5*W1*4*LAMBDA} PS={10*LAMBDA+2*W1*4} AD={5*W1*4*LAMBDA} PD={10*LAMBDA+2*W1*4}
MP4 out1 d n3 vdd CMOSP W={W1*4} L={2*LAMBDA} AS={5*W1*4*LAMBDA} PS={10*LAMBDA+2*W1*4} AD={5*W1*4*LAMBDA} PD={10*LAMBDA+2*W1*4}
* NMOS transistors in parallel
MN1 out1 a gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
MN2 out1 b gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
MN3 out1 c gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
MN4 out1 d gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
x1 out out1 vdd gnd inv k=1
.ends or4

* Define 2-input NOR subcircuit
.subckt nor2 out a b vdd gnd k=1
* PMOS transistors in series
MP1 n1 a vdd vdd CMOSP W={W1*2} L={2*LAMBDA} AS={5*W1*2*LAMBDA} PS={10*LAMBDA+2*W1*2} AD={5*W1*2*LAMBDA} PD={10*LAMBDA+2*W1*2}
MP2 out b n1 vdd CMOSP W={W1*2} L={2*LAMBDA} AS={5*W1*2*LAMBDA} PS={10*LAMBDA+2*W1*2} AD={5*W1*2*LAMBDA} PD={10*LAMBDA+2*W1*2}
* NMOS transistors in parallel
MN1 out a gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
MN2 out b gnd gnd CMOSN W={W2*k} L={2*LAMBDA} AS={5*W2*k*LAMBDA} PS={10*LAMBDA+2*k*W2} AD={5*W2*k*LAMBDA} PD={10*LAMBDA+2*k*W2}
.ends nor2

* 2-input NAND subcircuit
.subckt nand2 out a b vdd gnd k=1
* PMOS transistors in parallel
MP1 out a vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
MP2 out b vdd vdd CMOSP W={W1*k} L={2*LAMBDA} AS={5*W1*k*LAMBDA} PS={10*LAMBDA+2*W1*k} AD={5*W1*k*LAMBDA} PD={10*LAMBDA+2*W1*k}
* NMOS transistors in series
MN1 out a n1 gnd CMOSN W={W2*2} L={2*LAMBDA} AS={5*W2*2*LAMBDA} PS={10*LAMBDA+2*2*W2} AD={5*W2*2*LAMBDA} PD={10*LAMBDA+2*2*W2}
MN2 n1 b gnd gnd CMOSN W={W2*2} L={2*LAMBDA} AS={5*W2*2*LAMBDA} PS={10*LAMBDA+2*2*W2} AD={5*W2*2*LAMBDA} PD={10*LAMBDA+2*2*W2}
.ends nand2

* 2-input XOR subcircuit
.subckt xor2 out a b vdd gnd
x1 out1 a b vdd gnd nor2 k=1
x2 out2 a b vdd gnd and2 k=1
x3 out out1 out2 vdd gnd nor2 k=1
.ends xor2
************************************************************ :) gates end :)  ********************************************************************


************************************************************  TSPC_D_FLIP FLOP *******************************************************************
.subckt TSPC_DFF D Q clk Vdd gnd k=1
* Master Stage
M1 c1 D Vdd Vdd CMOSP W={k*w1} L={2*LAMBDA} AS={k*5*w1*LAMBDA} PS={10*LAMBDA+k*2*w1}  AD={k*5*w1*LAMBDA} PD={10*LAMBDA+k*2*w1}
M2 x clk c1 Vdd CMOSP W={k*w1} L={2*LAMBDA} AS={k*5*w1*LAMBDA} PS={10*LAMBDA+k*2*w1} AD={k*5*w1*LAMBDA} PD={10*LAMBDA+k*2*w1}
M3 x D gnd gnd CMOSN W={k*w2} L={2*LAMBDA} AS={k*5*w2*LAMBDA} PS={10*LAMBDA+k*2*w2}  AD={k*5*w2*LAMBDA} PD={10*LAMBDA+k*2*w2}

* Slave Stage
M4 y clk Vdd Vdd CMOSP W={k*w1} L={2*LAMBDA} AS={k*5*w1*LAMBDA} PS={10*LAMBDA+k*2*w1}  AD={k*5*w1*LAMBDA} PD={10*LAMBDA+k*2*w1}
M5 y x c2 gnd CMOSN W={k*w2} L={2*LAMBDA} AS={k*5*w2*LAMBDA} PS={10*LAMBDA+k*2*w2}  AD={k*5*w2*LAMBDA} PD={10*LAMBDA+k*2*w2}
M6 c2 clk gnd gnd CMOSN W={k*w2} L={2*LAMBDA} AS={k*5*w2*LAMBDA} PS={10*LAMBDA+k*2*w2}  AD={k*5*w2*LAMBDA} PD={10*LAMBDA+k*2*w2}

* Output Stage
M7 q_bar y Vdd Vdd CMOSP W={k*w1} L={2*LAMBDA} AS={k*5*w1*LAMBDA} PS={10*LAMBDA+k*2*w1}  AD={k*5*w1*LAMBDA} PD={10*LAMBDA+k*2*w1}
M8 q_bar clk c3 gnd CMOSN W={k*w2} L={2*LAMBDA} AS={k*5*w2*LAMBDA} PS={10*LAMBDA+k*2*w2} AD={k*5*w2*LAMBDA} PD={10*LAMBDA+k*2*w2}
M9 c3 y gnd gnd CMOSN W={k*w2} L={2*LAMBDA} AS={k*5*w2*LAMBDA} PS={10*LAMBDA+k*2*w2}  AD={k*5*w2*LAMBDA} PD={10*LAMBDA+k*2*w2}

* Final Output Inversion
M10 q q_bar Vdd Vdd CMOSP W={k*w1} L={2*LAMBDA} AS={k*5*w1*LAMBDA} PS={10*LAMBDA+k*2*w1}  AD={k*5*w1*LAMBDA} PD={10*LAMBDA+k*2*w1}
M11 q q_bar gnd gnd CMOSN W={k*w2} L={2*LAMBDA} AS={k*5*w2*LAMBDA} PS={10*LAMBDA+k*2*w2}  AD={k*5*w2*LAMBDA} PD={10*LAMBDA+k*2*w2}
.ends TSPC_DFF

*********************************************************** PASSING VALUES WITH FLIP FLOPS  (INITIAL FF) *************************************
XDFF1 a0_in a0_out clk Vdd gnd TSPC_DFF k=1
XDFF2 a1_in a1_out clk Vdd gnd TSPC_DFF k=1
XDFF3 a2_in a2_out clk Vdd gnd TSPC_DFF k=1
XDFF4 a3_in a3_out clk Vdd gnd TSPC_DFF k=1
XDFF5 b0_in b0_out clk Vdd gnd TSPC_DFF k=1
XDFF6 b1_in b1_out clk Vdd gnd TSPC_DFF k=1
XDFF7 b2_in b2_out clk Vdd gnd TSPC_DFF k=1
XDFF8 b3_in b3_out clk Vdd gnd TSPC_DFF k=1



************************************************************ Propagate & Generate (P/G)  ********************************************************************
x0_Xor2 p0 a0_out b0_out vdd gnd xor2 
x1_Xor2 p1 a1_out b1_out vdd gnd xor2 
x2_Xor2 p2 a2_out b2_out vdd gnd xor2 
x3_Xor2 p3 a3_out b3_out vdd gnd xor2 

x0_and2 g0 a0_out b0_out vdd gnd and2 k=1
x1_and2 g1 a1_out b1_out vdd gnd and2 k=1
x2_and2 g2 a2_out b2_out vdd gnd and2 k=1
x3_and2 g3 a3_out b3_out vdd gnd and2 k=1

************************************************************  Carry look ahead (CLA)************************************************************************

Xand2_k1 k1 p1 g0 vdd gnd and2 k=1
Xand2_k2 k2 p2 g1 vdd gnd and2 k=1
Xand2_k3 k3 p3 g2 vdd gnd and2 k=1
Xand3_k4 k4 p2 p1 g0 vdd gnd and3 k=1
Xand3_k5 k5 p3 p2 g1 vdd gnd and3 k=1
Xand4_k6 k6 p3 p2 p1 g0 vdd gnd and4 k=1

x0_and21 c1 a0_out b0_out vdd gnd and2 k=1
Xor2_1 c2 k1 g1 vdd gnd or2 k=1
Xor3_1 c3 k4 k2 g2 vdd gnd or3 k=1
Xor4_1 c4_in k6 k5 k3 g3 vdd gnd or4 k=1


************************************************************  SUM BLOCK ************************************************************************************
 
**** SUM BLOCK ****
x4_Xor2 s0_in p0 c0 vdd gnd xor2
x5_Xor2 s1_in p1 c1 vdd gnd xor2 
x6_Xor2 s2_in p2 c2 vdd gnd xor2 
x7_Xor2 s3_in p3 c3 vdd gnd xor2

*********************************************************** PASSING VALUES WITH FLIP FLOPS  (FINAL FF) *************************************
XDFF9 p0 s0_out clk Vdd gnd TSPC_DFF k=1
XDFF10 s1_in s1_out clk Vdd gnd TSPC_DFF k=1
XDFF11 s2_in s2_out clk Vdd gnd TSPC_DFF k=1
XDFF12 s3_in s3_out clk Vdd gnd TSPC_DFF k=1
XDFF13 c4_in c4_out clk Vdd gnd TSPC_DFF k=1

*******************************************************************loading outout to a inveter *********************************************************************
xinverter1 dont_care_1 s0_out vdd gnd inv k=1
xinverter2 dont_care_2 s1_out vdd gnd inv k=1
xinverter3 dont_care_3 s2_out vdd gnd inv k=1
xinverter4 dont_care_4 s3_out vdd gnd inv k=1
xinverter5 dont_care_5 s4_out vdd gnd inv k=1
************************************************************  transient analysis ************************************************************************************


* Analysis commands
.tran 0.1n 10n

.measure tran delay_dff_in
+TRIG v(clk) VAL=0.9 RISE=1
+TARG v(b3_out) VAL=0.9 RISE=1

.measure tran delay_outputff
+TRIG v(clk) VAL=0.9 RISE=2
+TARG v(s3_out) VAL=0.9 RISE=2

.measure tran delay_cla_a0out__s3
+TRIG v(a0_out) VAL=0.9 RISE=1
+TARG v(s3_in) VAL=0.9 RISE=1

* Control commands
.control
set color0=black
set color1=white
set xbrushwidth=2
run

* Plot results
set curplottitle=Somish_singh_nol-2024122003-question-9-part-ngspice
plot a0_in a1_in+4 a2_in+8 a3_in+12 b0_in+2 b1_in+6 b2_in+10 b3_in+14 clk+16

* Plot results
set curplottitle=Somish_singh_nol-2024122003-question-9-part-ngspice  
plot a0_out a1_out+4 a2_out+8 a3_out+12 b0_out+2 b1_out+6 b2_out+10 b3_out+14 clk+16

set curplottitle=Somish_singh_nol-2024122003-question-9-part-ngspice  
plot s0_out s1_out+2 s2_out+4 s3_out+6 c4_out+8 clk+10

set curplottitle=Somish_singh_nol-2024122003-question-9-part-ngspice  
plot p0 s1_in+2 s2_in+4 s3_in+6 c4_in+8 clk+10

set curplottitle=Somish_singh_nol-2024122003-question-9-part-ngspice  
plot p0 p1+2 p2+4 p3+6 clk+8

set curplottitle=Somish_singh_nol-2024122003-question-9-part-ngspice  
plot g0 g1+2 g2+4 g3+6 clk+8

.endc

.end

