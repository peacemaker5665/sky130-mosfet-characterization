v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 10 30 10 60 {lab=0}
N -40 60 10 60 {lab=0}
N 120 30 120 60 {lab=0}
N 170 60 240 60 {lab=0}
N 240 30 240 60 {lab=0}
N 360 30 360 60 {lab=0}
N 60 60 120 60 {lab=0}
N -40 -90 -40 60 {lab=0}
N 60 -100 60 60 {lab=0}
N 170 -90 170 60 {lab=0}
N 280 -80 280 60 {lab=0}
N -40 -150 10 -150 {lab=#net1}
N 10 -150 10 -30 {lab=#net1}
N 170 -150 240 -150 {lab=#net2}
N 240 -150 240 -30 {lab=#net2}
N 280 -140 360 -140 {lab=#net3}
N 360 -140 360 -30 {lab=#net3}
N 360 -0 450 -0 {lab=0}
N 450 0 450 60 {lab=0}
N 360 60 450 60 {lab=0}
N -100 -60 -100 -0 {lab=#net4}
N 200 -60 320 -60 {lab=#net4}
N 320 -60 320 -0 {lab=#net4}
N 200 -60 200 -0 {lab=#net4}
N 80 -60 80 -0 {lab=#net4}
N -30 -60 -30 -0 {lab=#net4}
N 10 -0 30 -0 {lab=0}
N 30 -0 30 60 {lab=0}
N 120 -0 150 -0 {lab=0}
N 150 -0 150 60 {lab=0}
N 240 -0 260 -0 {lab=0}
N 260 -0 260 60 {lab=0}
N -100 60 -40 60 {lab=0}
N 30 60 60 60 {lab=0}
N 150 60 170 60 {lab=0}
N 260 60 280 60 {lab=0}
N 80 -60 200 -60 {lab=#net4}
N -30 -60 80 -60 {lab=#net4}
N -100 -60 -30 -60 {lab=#net4}
N 10 60 30 60 {lab=0}
N 120 60 150 60 {lab=0}
N 240 60 260 60 {lab=0}
N 280 60 360 60 {lab=0}
N 60 -160 120 -160 {lab=#net5}
N 120 -160 120 -30 {lab=#net5}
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
C {vsource.sym} -40 -120 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -100 60 0 0 {name=l1 lab=0}
C {code_shown.sym} -240 210 0 0 {name=s1
only_toplevel=false
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.control
dc V1 0 1.8 0.01
let id1 = -i(v2)
let id2 = -i(v3)
let id3 = -i(v4)
let id4 = -i(v5)

plot id1 id2 id3 id4
.endc"}
C {vsource.sym} 60 -130 0 0 {name=V3 value=1.8 savecurrent=false}
C {vsource.sym} 170 -120 0 0 {name=V4 value=1.8 savecurrent=false}
C {vsource.sym} 280 -110 0 0 {name=V5 value=1.8 savecurrent=false}
C {sky130_fd_pr/nfet_01v8.sym} 100 0 0 0 {name=M2
W=2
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
C {sky130_fd_pr/nfet_01v8.sym} 220 0 0 0 {name=M3
W=4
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
C {sky130_fd_pr/nfet_01v8.sym} 340 0 0 0 {name=M4
W=8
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
