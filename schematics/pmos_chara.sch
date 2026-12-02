v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -150 -40 -80 -40 {lab=#net1}
N -80 -40 -80 -10 {lab=#net1}
N -40 -60 -40 -40 {lab=#net2}
N -40 -60 110 -60 {lab=#net2}
N 110 -60 110 -40 {lab=#net2}
N -150 20 -40 20 {lab=0}
N -40 20 110 20 {lab=0}
N -40 -10 50 -10 {lab=#net2}
N 50 -60 50 -10 {lab=#net2}
C {sky130_fd_pr/pfet_01v8.sym} -60 -10 0 0 {name=M1
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {vsource.sym} -150 -10 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} 110 -10 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -40 20 0 0 {name=l1 lab=0}
C {code_shown.sym} -120 80 0 0 {name=s1
only_toplevel=false
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.control
dc v1 1.8 0 -0.01
let isd = -i(v2)
let vsg = 1.8-v(net1)
plot isd vs vsg
.endc"}
