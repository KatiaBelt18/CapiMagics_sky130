v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 210 -10 230 -10 {lab=TE}
N 230 -10 230 -0 {lab=TE}
N 130 -10 150 -10 {lab=#net1}
N 130 10 160 10 {lab=BE}
N 160 10 160 80 {lab=BE}
N 160 80 230 80 {lab=BE}
N 230 60 230 80 {lab=BE}
C {iopin.sym} -350 -230 0 1 {name=p1 lab=vdd}
C {iopin.sym} -350 -190 0 1 {name=p6 lab=vss}
C {lab_pin.sym} -350 -190 2 0 {name=p7 sig_type=std_logic lab=vss}
C {lab_pin.sym} -350 -230 2 0 {name=p8 sig_type=std_logic lab=vdd}
C {iopin.sym} -350 -100 0 1 {name=p11 lab=vpre}
C {iopin.sym} -350 -50 0 1 {name=p12 lab=nvpre}
C {lab_pin.sym} -350 -100 2 0 {name=p13 sig_type=std_logic lab=vpre}
C {lab_pin.sym} -350 -50 2 0 {name=p14 sig_type=std_logic lab=nvpre}
C {lab_pin.sym} -350 0 2 0 {name=p17 sig_type=std_logic lab=nvpost}
C {iopin.sym} -350 0 0 1 {name=p18 lab=nvpost}
C {lab_pin.sym} -350 50 2 0 {name=p20 sig_type=std_logic lab=vpost}
C {iopin.sym} -350 50 0 1 {name=p5 lab=vpost}
C {iopin.sym} -350 -150 0 1 {name=p2 lab=i_post}
C {lab_pin.sym} -350 -150 2 0 {name=p10 sig_type=std_logic lab=i_post}
C {lab_pin.sym} -20 -120 2 0 {name=p3 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -20 50 2 0 {name=p4 sig_type=std_logic lab=vss}
C {lab_pin.sym} 130 -40 2 0 {name=p9 sig_type=std_logic lab=i_post}
C {lab_pin.sym} -170 -50 2 1 {name=p15 sig_type=std_logic lab=vpre}
C {lab_pin.sym} -170 -20 2 1 {name=p16 sig_type=std_logic lab=nvpre}
C {lab_pin.sym} 130 -60 2 0 {name=p19 sig_type=std_logic lab=nvpost}
C {lab_pin.sym} 130 -80 2 0 {name=p21 sig_type=std_logic lab=vpost}
C {code_shown.sym} -200 -190 0 0 {name=s1 only_toplevel=false value=".include /foss/designs/libs/snn_analog/stdp/sch/stdp.spice 
.save v(TE) v(BE) i(Vmeas)"}
C {libs/snn_analog/stdp/sch/memristor/rram_v0.sym} 230 30 0 1 {name=R1
model=rram_v0
spiceprefix=X
}
C {ammeter.sym} 180 -10 1 0 {name=Vmeas savecurrent=true spice_ignore=0}
C {lab_pin.sym} 220 -10 2 0 {name=p22 sig_type=std_logic lab=TE}
C {lab_pin.sym} 230 80 2 0 {name=p23 sig_type=std_logic lab=BE}
C {libs/snn_analog/stdp/sch/stdp_sm.sym} -20 -10 0 0 {name=x2
}
C {libs/snn_analog/stdp/sch/stdp_pex.sym} 40 260 0 0 {name=x1
spice_ignore=true}
