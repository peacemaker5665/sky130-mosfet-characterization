v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -180 -40 -180 -0 {lab=VD}
N -180 -40 10 -40 {lab=VD}
N 10 -40 10 -30 {lab=VD}
N -100 -0 -30 -0 {lab=VG}
N 10 30 10 60 {lab=0}
N -100 60 10 60 {lab=0}
N -180 60 -100 60 {lab=0}
N -100 60 -100 90 {lab=0}
N 10 -0 100 0 {lab=0}
N 100 -0 100 60 {lab=0}
N 10 60 100 60 {lab=0}
C {sky130_fd_pr/nfet_01v8.sym} -10 0 0 0 {name=M1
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
model=nfet_01v8
spiceprefix=X
}
C {vsource.sym} -100 30 0 0 {name=V1 value=0 savecurrent=false}
C {vsource.sym} -180 30 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -100 90 0 0 {name=l1 lab=0}
C {code_shown.sym} -240 210 0 0 {name=s1
only_toplevel=false
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.control
dc V1 0 1.8 0.01
plot -i(V2)
.endc"}
C {lab_pin.sym} 10 -40 1 0 {name=p1 sig_type=std_logic lab=VD}
C {lab_pin.sym} -100 0 1 0 {name=p5 sig_type=std_logic lab=VG}
