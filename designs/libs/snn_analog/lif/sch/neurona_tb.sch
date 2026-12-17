v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 -1120 30 -320 430 {flags=graph
y1=-0.00035
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=0.0001
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node="\\"Pulsos de la neurona Prelayout; spike\\""
color=18
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 -250 30 550 430 {flags=graph
y1=-0.012
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=0.0001
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node="\\"Pulsos de la neurona Postlayout; spike_pex\\""
color=12
dataset=-1
unitx=1
logx=0
logy=0
}
N -580 -160 -580 -130 {lab=#net1
}
N -580 -240 -580 -220 {lab=Vdd
}
N -580 -240 -550 -240 {lab=Vdd
}
N -550 -260 -550 -240 {lab=Vdd
}
N -580 -130 -520 -130 {lab=#net1
}
N -550 -240 -420 -240 {lab=Vdd
}
N -420 -240 -420 -190 {lab=Vdd
}
N -380 -150 -340 -150 {lab=spike_pex
}
N -380 -100 -340 -100 {lab=spike_neg_pex
}
N -200 -140 -200 -130 {lab=#net1
spice_ignore=true}
N -200 -130 -150 -130 {lab=#net1
spice_ignore=true}
N -200 -230 -200 -200 {lab=Vdd
spice_ignore=true}
N -200 -230 -50 -230 {lab=Vdd
spice_ignore=true}
N -50 -230 -50 -190 {lab=Vdd
spice_ignore=true}
N -120 -250 -120 -230 {lab=Vdd
spice_ignore=true}
N -10 -150 30 -150 {lab=spike
spice_ignore=true}
N -10 -100 30 -100 {lab=spike_neg
spice_ignore=true}
N -880 -220 -880 -200 {lab=Vdd}
C {code_shown.sym} -1570 -660 0 0 {name="spice" only_toplevel="false" value=".include /foss/designs/libs/snn_analog/lif/sch/neurona.spice
.tran 0.2n 50u
.control
 save spike spike_pex i(v1)
 option klu
 echo \\"I_in_nA, Frecuencia_kHz\\" > /foss/designs/libs/snn_analog/simulaciones/barrido_lif.csv
 
 foreach corr 20n 60n 100n 120n 150n 200n 280n
   alter @i0[dc] = $corr
   run

 meas tran t1 WHEN v(spike_pex)=0.9 RISE=2
 meas tran t2 WHEN v(spike_pex)=0.9 RISE=3

 let f_khz = (1 / (t2 - t1)) /1e3
 let i_na = $corr * 1e9

 print i_na f_khz
 echo \\"$&i_na, $&f_khz\\" >> /foss/designs/libs/snn_analog/simulaciones/barrido_lif.csv
 end
.endc"}
C {gnd.sym} -420 -60 0 0 {name=l3 lab=GND
}
C {lab_pin.sym} 30 -150 2 0 {name=p3 sig_type=std_logic lab=spike
spice_ignore=true}
C {lab_pin.sym} 30 -100 2 0 {name=p4 sig_type=std_logic lab=spike_neg
spice_ignore=true}
C {lab_pin.sym} -550 -260 2 1 {name=p7 sig_type=std_logic lab=Vdd
}
C {isource.sym} -580 -190 0 0 {name=I0 value=285n
}
C {sky130_fd_pr/corner.sym} -430 -590 0 0 {name=CORNER only_toplevel=false corner=tt}
C {devices/launcher.sym} -20 -440 0 0 {name=h17 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran
"
}
C {libs/snn_analog/lif/sch/neurona.sym} -10 -130 0 0 {name=x1
spice_ignore=true}
C {libs/snn_analog/lif/sch/neurona_pex.sym} -380 -130 0 0 {name=x2
}
C {isource.sym} -200 -170 0 0 {name=I1 value=285n
spice_ignore=true}
C {lab_pin.sym} -120 -250 2 1 {name=p1 sig_type=std_logic lab=Vdd
spice_ignore=true}
C {gnd.sym} -50 -60 0 0 {name=l2 lab=GND
spice_ignore=true}
C {lab_pin.sym} -340 -150 2 0 {name=p2 sig_type=std_logic lab=spike_pex
}
C {lab_pin.sym} -340 -100 2 0 {name=p6 sig_type=std_logic lab=spike_neg_pex
}
C {vsource.sym} -880 -170 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -880 -140 0 0 {name=l1 lab=GND}
C {lab_pin.sym} -880 -220 2 1 {name=p5 sig_type=std_logic lab=Vdd}
C {code_shown.sym} -1640 -40 0 0 {name=s1 only_toplevel=false value="meas tran I_avg AVG i(v1) from=20u to=100u
 meas tran I_peak MIN i(v1) from=20u to=100u
 
 let P_avg = abs(I_avg) *1.8
 let P_peak = abs(I_peak) * 1.8
 
 meas tran t_s1 WHEN v(spike_pex)=0.9 RISE=2
 meas tran t_s2 WHEN v(spike_pex)=0.9 RISE=3
 let T_spike = t_s2 - t_s1
 let f_spike = 1 / T_spike
 let E_spike_pJ = (P_avg * T_spike) * 1e12

 print P_avg P_peak f_spike E_spike_pJ"
 write /foss/designs/libs/snn_analog/simulaciones/neurona_tb.raw
spice_ignore=true}
