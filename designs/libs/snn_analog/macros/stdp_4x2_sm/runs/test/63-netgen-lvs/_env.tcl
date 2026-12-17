set ::env(STEP_ID) Netgen.LVS
set ::env(TECH_LEF) /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__nom.tlef
set ::env(MACRO_LEFS) "/foss/designs/libs/snn_analog/stdp/lef/stdp.lef /foss/designs/libs/snn_analog/current_limit/lef/current_limit.lef"
set ::env(VDD_PIN) VPWR
set ::env(GND_PIN) VGND
set ::env(TECH_LEFS) "\"nom_*\" /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__nom.tlef \"min_*\" /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__min.tlef \"max_*\" /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__max.tlef"
set ::env(PRIMARY_GDSII_STREAMOUT_TOOL) klayout
set ::env(DEFAULT_CORNER) nom_tt_025C_1v80
set ::env(STA_CORNERS) "nom_tt_025C_1v80 nom_ss_100C_1v60 nom_ff_n40C_1v95 min_tt_025C_1v80 min_ss_100C_1v60 min_ff_n40C_1v95 max_tt_025C_1v80 max_ss_100C_1v60 max_ff_n40C_1v95"
set ::env(RT_MIN_LAYER) met2
set ::env(RT_MAX_LAYER) met4
set ::env(SCL_GROUND_PINS) "VGND VNB"
set ::env(SCL_POWER_PINS) "VPWR VPB"
set ::env(TRISTATE_CELLS) "\"sky130_fd_sc_hd__ebuf*\""
set ::env(FILL_CELLS) "sky130_fd_sc_hd__fill_2 sky130_fd_sc_hd__fill_1"
set ::env(DECAP_CELLS) sky130_fd_sc_hd__decap_3
set ::env(LIB) "\"*_tt_025C_1v80\" /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib \"*_ss_100C_1v60\" /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ss_100C_1v60.lib \"*_ff_n40C_1v95\" /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ff_n40C_1v95.lib"
set ::env(CELL_LEFS) "/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lef/sky130_fd_sc_hd.lef /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lef/sky130_ef_sc_hd.lef"
set ::env(CELL_GDS) /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/gds/sky130_fd_sc_hd.gds
set ::env(CELL_VERILOG_MODELS) "/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/primitives.v /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd.v"
set ::env(CELL_BB_VERILOG_MODELS) "/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd__blackbox.v /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/verilog/sky130_fd_sc_hd__blackbox_pp.v"
set ::env(CELL_SPICE_MODELS) "/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__decap_12.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__decap_20_12.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__decap_40_12.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__decap_60_12.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__decap_80_12.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__fill_12.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__fill_2.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__fill_4.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_ef_sc_hd__fill_8.spice /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice"
set ::env(CELL_CDLS) /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/cdl/sky130_fd_sc_hd.cdl
set ::env(SYNTH_EXCLUDED_CELL_FILE) /foss/pdks/sky130A/libs.tech/librelane/sky130_fd_sc_hd/no_synth.cells
set ::env(PNR_EXCLUDED_CELL_FILE) /foss/pdks/sky130A/libs.tech/librelane/sky130_fd_sc_hd/drc_exclude.cells
set ::env(OUTPUT_CAP_LOAD) 33.442
set ::env(MAX_FANOUT_CONSTRAINT) 10
set ::env(MAX_TRANSITION_CONSTRAINT) 0.75
set ::env(MAX_CAPACITANCE_CONSTRAINT) 0.2
set ::env(CLOCK_UNCERTAINTY_CONSTRAINT) 0.25
set ::env(CLOCK_TRANSITION_CONSTRAINT) 0.1499999999999999944488848768742172978818416595458984375
set ::env(TIME_DERATING_CONSTRAINT) 5
set ::env(IO_DELAY_CONSTRAINT) 20
set ::env(SYNTH_DRIVING_CELL) sky130_fd_sc_hd__inv_2/Y
set ::env(SYNTH_TIEHI_CELL) sky130_fd_sc_hd__conb_1/HI
set ::env(SYNTH_TIELO_CELL) sky130_fd_sc_hd__conb_1/LO
set ::env(SYNTH_BUFFER_CELL) sky130_fd_sc_hd__buf_2/A/X
set ::env(PLACE_SITE) unithd
set ::env(CELL_PAD_EXCLUDE) "\"sky130_fd_sc_hd__tap*\" \"sky130_fd_sc_hd__decap*\" \"sky130_ef_sc_hd__decap*\" \"sky130_fd_sc_hd__fill*\""
set ::env(DIODE_CELL) sky130_fd_sc_hd__diode_2/DIODE
set ::env(WELLTAP_CELL) sky130_fd_sc_hd__tapvpwrvgnd_1
set ::env(ENDCAP_CELL) sky130_fd_sc_hd__decap_3
set ::env(DESIGN_NAME) stdp_4x2
set ::env(CLOCK_PERIOD) 10
set ::env(VDD_NETS) vdd
set ::env(GND_NETS) vss
set ::env(DIE_AREA) "0 0 80 110"
set ::env(MACROS) "stdp \"gds /foss/designs/libs/snn_analog/stdp/gds/stdp_sm.gds lef /foss/designs/libs/snn_analog/stdp/lef/stdp.lef instances \\\"x1 \\\\\\\"location \\\\\\\\\\\\\\\"5 85\\\\\\\\\\\\\\\" orientation N\\\\\\\" x2 \\\\\\\"location \\\\\\\\\\\\\\\"5 60\\\\\\\\\\\\\\\" orientation N\\\\\\\" x3 \\\\\\\"location \\\\\\\\\\\\\\\"5 35\\\\\\\\\\\\\\\" orientation N\\\\\\\" x4 \\\\\\\"location \\\\\\\\\\\\\\\"5 10\\\\\\\\\\\\\\\" orientation N\\\\\\\" x5 \\\\\\\"location \\\\\\\\\\\\\\\"32 85\\\\\\\\\\\\\\\" orientation N\\\\\\\" x6 \\\\\\\"location \\\\\\\\\\\\\\\"32 60\\\\\\\\\\\\\\\" orientation N\\\\\\\" x7 \\\\\\\"location \\\\\\\\\\\\\\\"32 35\\\\\\\\\\\\\\\" orientation N\\\\\\\" x8 \\\\\\\"location \\\\\\\\\\\\\\\"32 10\\\\\\\\\\\\\\\" orientation N\\\\\\\"\\\" vh /foss/designs/libs/snn_analog/stdp/verilog/stdp.v nl \\\"\\\" pnl \\\"\\\" spef \\\"\\\" lib \\\"\\\\\\\"*\\\\\\\" /foss/designs/libs/snn_analog/stdp/lib/stdp.lib\\\" spice /foss/designs/libs/snn_analog/stdp/spice/stdp.spice sdf \\\"\\\" json_h None\" current_limit \"gds /foss/designs/libs/snn_analog/current_limit/gds/current_limit.gds lef /foss/designs/libs/snn_analog/current_limit/lef/current_limit.lef instances \\\"x9 \\\\\\\"location \\\\\\\\\\\\\\\"58 35\\\\\\\\\\\\\\\" orientation N\\\\\\\" x10 \\\\\\\"location \\\\\\\\\\\\\\\"58 60\\\\\\\\\\\\\\\" orientation N\\\\\\\"\\\" vh /foss/designs/libs/snn_analog/current_limit/verilog/current_limit.v nl \\\"\\\" pnl \\\"\\\" spef \\\"\\\" lib \\\"\\\" spice /foss/designs/libs/snn_analog/current_limit/spice/current_limit.spice sdf \\\"\\\" json_h None\""
set ::env(EXTRA_LEFS) "/foss/designs/libs/snn_analog/stdp/lef/stdp.lef /foss/designs/libs/snn_analog/current_limit/lef/current_limit.lef"
set ::env(EXTRA_GDS) "/foss/designs/libs/snn_analog/stdp/gds/stdp.gds /foss/designs/libs/snn_analog/current_limit/gds/current_limit.gds"
set ::env(FALLBACK_SDC) /usr/local/lib/python3.12/dist-packages/librelane/scripts/base.sdc
set ::env(PAD_LIBS) ""
set ::env(PAD_EDGE_SPACING) 0
set ::env(MAGIC_EXT_USE_GDS) 0
set ::env(NETGEN_SETUP) /foss/pdks/sky130A/libs.tech/netgen/sky130A_setup.tcl
set ::env(LVS_INCLUDE_MARCO_NETLISTS) 0
set ::env(CURRENT_SPICE) /foss/designs/libs/snn_analog/macros/stdp_4x2_sm/runs/test/61-magic-spiceextraction/stdp_4x2.spice
set ::env(CURRENT_PNL) /foss/designs/libs/snn_analog/macros/stdp_4x2_sm/runs/test/39-openroad-detailedrouting/stdp_4x2.pnl.v
