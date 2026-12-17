v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 -885 265 -85 665 {flags=graph
y1=-0.0086
y2=1.9
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=0.0002
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
hilight_wave=1
color="4 15"
node="vpre1
vpost"}
B 2 -60 260 740 660 {flags=graph
y1=170000
y2=730000
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=0.0002
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
hilight_wave=1
color=4
node="\\"memristancia;x1.be x1.te - i(v.x1.vmeas) /\\""}
N -50 -10 10 -10 {lab=vpost}
N -50 30 -20 30 {lab=#net1}
N -20 30 -20 90 {lab=#net1}
N -520 -95 -520 -65 {lab=Vdd}
N -470 10 -350 10 {lab=nvpre1}
N -775 -10 -775 -0 {lab=#net2}
N -775 0 -600 0 {lab=#net2}
N -775 -90 -775 -70 {lab=Vdd}
N -480 -20 -410 -20 {lab=vpre1}
N -410 -20 -410 -10 {lab=vpre1}
N -410 -10 -350 -10 {lab=vpre1}
N -480 30 -470 30 {lab=nvpre1}
N -470 10 -470 30 {lab=nvpre1}
N -520 70 -520 90 {lab=0}
N -50 10 10 10 {lab=nvpost}
N 10 10 10 40 {lab=nvpost}
N 150 10 210 10 {lab=#net3}
C {libs/snn_analog/lif/sch/neurona.sym} 10 10 0 1 {name=x3}
C {vsource.sym} -835 50 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -835 80 0 0 {name=l2 lab=GND}
C {gnd.sym} -200 160 0 0 {name=l8 lab=GND}
C {gnd.sym} 50 80 0 0 {name=l9 lab=GND}
C {vdd.sym} -835 20 0 0 {name=l1 lab=VDD}
C {vdd.sym} 50 -50 0 0 {name=l6 lab=VDD}
C {sky130_fd_pr/corner.sym} -915 -350 0 0 {name=CORNER only_toplevel=false corner=tt}
C {code_shown.sym} -745 -375 0 0 {name=spice only_toplevel=false value=".tran 0.1u 200u
.control
 save all
 run
 write /foss/designs/libs/snn_analog/simulaciones/tb_stdp.raw
 let p_stdp = v(vdd) * vmeas1#branch
 meas tran P_stdp_prom AVG p_stdp from=0u to=200u
 meas tran P_stdp_max MAX p_stdp from=0u to=200u

.endc"}
C {devices/code_shown.sym} 72.5 -352.5 0 0 {name=MODELS2
only_toplevel=true
format="tcleval( @value )"
value="
*MADE BY JORGE ALEJANDRO JUAREZ LORA IPN

.subckt rram_v0 TE BE
	N1 TE BE rram_v0_model  
.ends rram_v0
.model rram_v0_model rram_v0_va
.control
	pre_osdi /foss/designs/libs/snn_analog/stdp/sch/memristor/rram_v0.osdi
.endc
"
spice_ignore=false}
C {lab_pin.sym} -20 -10 0 0 {name=p7 sig_type=std_logic lab=vpost}
C {lab_pin.sym} -10 10 0 0 {name=p8 sig_type=std_logic lab=nvpost}
C {lab_pin.sym} -520 -95 0 0 {name=p12 sig_type=std_logic lab=Vdd}
C {lab_pin.sym} -395 -10 1 0 {name=p13 sig_type=std_logic lab=vpre1}
C {lab_pin.sym} -395 10 3 0 {name=p14 sig_type=std_logic lab=nvpre1}
C {libs/snn_analog/lif/sch/neurona.sym} -480 0 0 0 {name=x6}
C {isource.sym} -775 -40 0 0 {name=I0 value="PWL( 0 280n 99u 280n 100u 0)"}
C {lab_pin.sym} -775 -90 0 0 {name=p1 sig_type=std_logic lab=Vdd}
C {ammeter.sym} -20 120 0 0 {name=Vmeas savecurrent=true spice_ignore=0}
C {gnd.sym} -20 150 0 0 {name=l4 lab=GND}
C {gnd.sym} -520 90 0 0 {name=l7 lab=0}
C {isource.sym} 210 -20 0 0 {name=I1 value="PWL( 0 0 99u 0 100u 280n)"}
C {vdd.sym} 210 -50 0 0 {name=l3 lab=VDD}
C {libs/snn_analog/stdp/sch/stdp.sym} -200 30 0 0 {name=x1}
C {devices/launcher.sym} 470 -100 0 0 {name=h1 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran
"
}
C {code_shown.sym} -1125 135 0 0 {name=spice1 only_toplevel=false value=".tran 0.1u 200u
.control
 save vpre1, vpost, x1.be, x1.te, i(v.x1.vmeas)
 run
 write /foss/designs/libs/snn_analog/simulaciones/tb_stdp.raw
.endc"
spice_ignore=true}
C {ammeter.sym} -200 130 0 0 {name=Vmeas1 savecurrent=true spice_ignore=0}
C {vdd.sym} -200 -60 0 0 {name=l5 lab=VDD}
