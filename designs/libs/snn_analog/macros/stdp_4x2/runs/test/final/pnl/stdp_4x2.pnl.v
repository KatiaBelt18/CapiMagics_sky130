module stdp_4x2 (i_post1,
    i_post2,
    nvpost1,
    nvpost2,
    nvpre1,
    nvpre2,
    nvpre3,
    nvpre4,
    vdd,
    vpost1,
    vpost2,
    vpre1,
    vpre2,
    vpre3,
    vpre4,
    vss);
 output i_post1;
 output i_post2;
 input nvpost1;
 input nvpost2;
 input nvpre1;
 input nvpre2;
 input nvpre3;
 input nvpre4;
 inout vdd;
 input vpost1;
 input vpost2;
 input vpre1;
 input vpre2;
 input vpre3;
 input vpre4;
 inout vss;

 wire net7;
 wire net8;

 stdp x1 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost1),
    .vpost(vpost1),
    .vpre(vpre1),
    .nvpre(nvpre1),
    .i_post(net7));
 current_limit x10 (.vdd(vdd),
    .vss(vss),
    .i_sum(net8),
    .ifwd(i_post2));
 stdp x2 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost1),
    .vpost(vpost1),
    .vpre(vpre2),
    .nvpre(nvpre2),
    .i_post(net7));
 stdp x3 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost1),
    .vpost(vpost1),
    .vpre(vpre3),
    .nvpre(nvpre3),
    .i_post(net7));
 stdp x4 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost1),
    .vpost(vpost1),
    .vpre(vpre4),
    .nvpre(nvpre4),
    .i_post(net7));
 stdp x5 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost2),
    .vpost(vpost2),
    .vpre(vpre1),
    .nvpre(nvpre1),
    .i_post(net8));
 stdp x6 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost2),
    .vpost(vpost2),
    .vpre(vpre2),
    .nvpre(nvpre2),
    .i_post(net8));
 stdp x7 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost2),
    .vpost(vpost2),
    .vpre(vpre3),
    .nvpre(nvpre3),
    .i_post(net8));
 stdp x8 (.vdd(vdd),
    .vss(vss),
    .nvpost(nvpost2),
    .vpost(vpost2),
    .vpre(vpre4),
    .nvpre(nvpre4),
    .i_post(net8));
 current_limit x9 (.vdd(vdd),
    .vss(vss),
    .i_sum(net7),
    .ifwd(i_post1));
endmodule
