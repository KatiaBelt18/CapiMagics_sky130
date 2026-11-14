module topcell (Vin,
    Vin_neg,
    vdd,
    vpost1,
    vpost2,
    vpre1,
    vpre2,
    vss);
 input Vin;
 input Vin_neg;
 inout vdd;
 output vpost1;
 output vpost2;
 output vpre1;
 output vpre2;
 inout vss;

 wire ifwd1_net;
 wire ifwd2_net;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire nvpost1_net;
 wire nvpost2_net;
 wire nvpre1_int;
 wire nvpre2_int;
 wire nvpre3_int;
 wire nvpre4_int;
 wire vpre3_int;
 wire vpre4_int;

 encoder u_encoder (.Vdd(vdd),
    .Vss(vss),
    .Vin(Vin),
    .Vin_neg(Vin_neg),
    .Iex_1_i(net3),
    .Iex_2_i(net4),
    .Iex_3_i(net5),
    .Iex_4_i(net6));
 layer_input u_layer_input (.Iext1(net3),
    .Iext2(net4),
    .Iext3(net5),
    .Iext4(net6),
    .nvout_1(nvpre1_int),
    .nvout_2(nvpre2_int),
    .nvout_3(nvpre3_int),
    .nvout_4(nvpre4_int),
    .vdd(vdd),
    .vout_1(vpre1),
    .vout_2(vpre2),
    .vout_3(vpre3_int),
    .vout_4(vpre4_int),
    .vss(vss));
 layer_output u_layer_output (.Iext1(ifwd1_net),
    .Iext2(ifwd2_net),
    .nvout_1(nvpost1_net),
    .nvout_2(nvpost2_net),
    .vdd(vdd),
    .vout_1(vpost1),
    .vout_2(vpost2),
    .vss(vss));
 stdp_4x2 u_stdp_4x2 (.i_post1(ifwd1_net),
    .i_post2(ifwd2_net),
    .nvpost1(nvpost1_net),
    .nvpost2(nvpost2_net),
    .nvpre1(nvpre1_int),
    .nvpre2(nvpre2_int),
    .nvpre3(nvpre3_int),
    .nvpre4(nvpre4_int),
    .vdd(vdd),
    .vpost1(vpost1),
    .vpost2(vpost2),
    .vpre1(vpre1),
    .vpre2(vpre2),
    .vpre3(vpre3_int),
    .vpre4(vpre4_int),
    .vss(vss));
endmodule
