.TITLE d flip flop
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u
.param W2 = {1.8u}
.param W1 = {2*W2}


* Power supply
Vdd vdd gnd DC 1.8

* Time parameters
.param td=0n
.param tr=0.1n
.param tf=0.1n
.param pw=5n
.param per=10n

* Test signals for inputs
* A inputs
Va0 a0 gnd PULSE(0 1.8 0n 0.1n 0.1n 10n 20n)
Va1 a1 gnd PULSE(0 1.8 0n 0.1n 0.1n 20n 40n)
Va2 a2 gnd PULSE(0 1.8 0n 0.1n 0.1n 40n 80n)
Va3 a3 gnd PULSE(0 1.8 0n 0.1n 0.1n 80n 160n)

* B inputs
Vb0 b0 gnd PULSE(0 1.8 0n 0.1n 0.1n 5n 20n)
Vb1 b1 gnd PULSE(0 1.8 0n 0.1n 0.1n 10n 40n)
Vb2 b2 gnd PULSE(0 1.8 0n 0.1n 0.1n 20n 80n)
Vb3 b3 gnd PULSE(0 1.8 0n 0.1n 0.1n 40n 160n)
* Cin input
Vcin cin gnd DC 0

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


************************************************************ Propagate & Generate (P/G)  ********************************************************************
x0_Xor2 p0 a0 b0 vdd gnd xor2 
x1_Xor2 p1 a1 b1 vdd gnd xor2 
x2_Xor2 p2 a2 b2 vdd gnd xor2 
x3_Xor2 p3 a3 b3 vdd gnd xor2 

x0_and2 g0 a0 b0 vdd gnd and2 k=1
x1_and2 g1 a1 b1 vdd gnd and2 k=1
x2_and2 g2 a2 b2 vdd gnd and2 k=1
x3_and2 g3 a3 b3 vdd gnd and2 k=1

************************************************************  Carry look ahead (CLA)************************************************************************
*d0 d1 d2 d3 d4 are my co
Xand2_k1 k1 p1 g0 vdd gnd and2 k=1
Xand2_k2 k2 p2 g1 vdd gnd and2 k=1
Xand2_k3 k3 p3 g2 vdd gnd and2 k=1
Xand3_k4 k4 p2 p1 g0 vdd gnd and3 k=1
Xand3_k5 k5 p3 p2 g1 vdd gnd and3 k=1
Xand4_k6 k6 p3 p2 p1 g0 vdd gnd and4 k=1

x0_and21 c1 a0 b0 vdd gnd and2 k=1
Xor2_1 c2 k1 g1 vdd gnd or2 k=1
Xor3_1 c3 k4 k2 g2 vdd gnd or3 k=1
Xor4_1 c4 k6 k5 k3 g3 vdd gnd or4 k=1


************************************************************  SUM BLOCK ************************************************************************************
x4_Xor2 s0 p0 cin vdd gnd xor2 
x5_Xor2 s1 p1 c1 vdd gnd xor2 
x6_Xor2 s2 p2 c2 vdd gnd xor2 
x7_Xor2 s3 p3 c3 vdd gnd xor2 

************************************************************  transient analysis ************************************************************************************

* Analysis commands
.tran 0.1n 90n

.measure tran rise_delay_4bit trig v(a3) val='SUPPLY' rise=1 targ v(s3) val='SUPPLY' rise=1 

* Control commands
.control
set color0=white
set color1=black
set xbrushwidth=2
run

* Plot results
plot a0 a1+4 a2+8 a3+12 b0+2 b1+6 b2+10 b3+14 
plot s0 s1+2 s2+4 s3+6 c4+8

*wrdata gate_test_results.txt v(a) v(b) v(inv_out) v(and2_out) v(or2_out) v(xor2_out) v(and3_out) v(or3_out) v(and4_out) v(or4_out)

*echo "Test Results Summary:"
*print v(a) v(b) v(inv_out) v(and2_out) v(or2_out) v(xor2_out)

.endc

.end
