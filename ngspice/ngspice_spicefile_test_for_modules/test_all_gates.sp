* Test circuit for all gates
.TITLE Logic Gates Test
.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
.param LAMBDA=0.09u
.param W2 = {1.8u}
.param W1 = {2*W2}


* Power supply
Vdd vdd gnd DC 1.8


* Test signals for two inputs
Va a gnd PULSE(0 1.8 0n 0 0 5n 10n)
Vb b gnd PULSE(0 1.8 2n 0 0 5n 10n)
* Additional inputs for 3 and 4 input gates
Vc c gnd PULSE(0 1.8 3n 0 0 5n 10n)
Vd d gnd PULSE(0 1.8 2n 0 0 5n 10n)

* Test signals for inputs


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



* Analysis commands
.tran 0.1n 90n

* Inverter test
Xinv1 inv_out a vdd gnd inv

* 2-input AND test
Xand2_1 and2_out a b vdd gnd and2

* 3-input AND test
Xand3_1 and3_out a b c vdd gnd and3

* 4-input AND test
Xand4_1 and4_out a b c d vdd gnd and4

* 2-input OR test
Xor2_1 or2_out a b vdd gnd or2

* 3-input OR test
Xor3_1 or3_out a b c vdd gnd or3

* 4-input OR test
Xor4_1 or4_out a b c d vdd gnd or4

* 2-input XOR test
Xxor2_1 xor2_out a b vdd gnd xor2

* Analysis commands
.tran 0.1n 20n

* Control commands
.control
set color0=white
set color1=black
set xbrushwidth=2
run

* Plot results
set curplottitle=Somish_singh_nol-2024122003-question-part-ngspice
plot a b+2 c+4 d+6 

set curplottitle=Somish_singh_nol-2024122003-question-part-ngspice
plot inv_out and2_out+2 or2_out+4 xor2_out+6

set curplottitle=Somish_singh_nol-2024122003-question-part-ngspice
plot and3_out or3_out+2 

set curplottitle=Somish_singh_nol-2024122003-question-part-ngspice
plot and4_out or4_out+2


.endc

.end

