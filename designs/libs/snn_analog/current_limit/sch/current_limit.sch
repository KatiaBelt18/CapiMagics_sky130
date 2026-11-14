v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -90 -120 -90 -80 {lab=i_sum}
N -90 -20 -90 20 {lab=#net1}
N -160 -50 -130 -50 {lab=#net1}
N -160 -50 -160 -0 {lab=#net1}
N -160 -0 -90 0 {lab=#net1}
N -90 -50 -30 -50 {lab=vdd}
N -30 -50 -30 -0 {lab=vdd}
N -90 50 -30 50 {lab=vdd}
N -30 0 -30 50 {lab=vdd}
N -30 -0 -10 -0 {lab=vdd}
N -90 80 -90 120 {lab=ifwd}
N -160 50 -130 50 {lab=ifwd}
N -160 50 -160 100 {lab=ifwd}
N -160 100 -90 100 {lab=ifwd}
N 60 -20 90 -20 {lab=vss}
N 60 -100 60 -20 {lab=vss}
N 60 -100 130 -100 {lab=vss}
N 130 -100 130 -50 {lab=vss}
N 130 10 130 50 {lab=vss}
N 130 50 210 50 {lab=vss}
N 210 -20 210 50 {lab=vss}
N 130 -20 210 -20 {lab=vss}
N 130 -100 210 -100 {lab=vss}
N 210 -100 210 -20 {lab=vss}
N 210 -100 230 -100 {lab=vss}
C {sky130_fd_pr/nfet_01v8.sym} 110 -20 0 0 {name=M3
W=0.5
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
C {sky130_fd_pr/pfet_01v8.sym} -110 -50 0 0 {name=M1
W=0.5
L=5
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
C {sky130_fd_pr/pfet_01v8.sym} -110 50 0 0 {name=M2
W=0.5
L=5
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
C {iopin.sym} -280 -20 0 1 {name=p1 lab=i_sum}
C {iopin.sym} -280 -80 0 1 {name=p2 lab=vss}
C {iopin.sym} -280 -50 0 1 {name=p3 lab=ifwd}
C {iopin.sym} -280 -110 0 1 {name=p4 lab=vdd}
C {lab_pin.sym} -280 -110 0 1 {name=p5 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -280 -80 0 1 {name=p6 sig_type=std_logic lab=vss}
C {lab_pin.sym} -280 -50 0 1 {name=p7 sig_type=std_logic lab=ifwd}
C {lab_pin.sym} -280 -20 0 1 {name=p8 sig_type=std_logic lab=i_sum}
C {lab_pin.sym} -90 -120 0 1 {name=p9 sig_type=std_logic lab=i_sum}
C {lab_pin.sym} -90 120 0 1 {name=p10 sig_type=std_logic lab=ifwd}
C {lab_pin.sym} -10 0 0 1 {name=p11 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 230 -100 0 1 {name=p12 sig_type=std_logic lab=vss}
