module stdp_4x2 (
    inout  vdd,
    inout  vss,
        
    input  nvpre1,
    input  vpre1,
    input  vpre2,
    input  nvpre2,
    input  vpre3,
    input  nvpre3,
    input  vpre4,
    input  nvpre4,
    
    input  vpost1,
    input  nvpost1,
    input  vpost2,
    input  nvpost2,

    output i_post1,
    output i_post2
);

    wire net7, net8;

    // ---- Arreglo de sinapsis STDP 4x2 ----
    stdp x1 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre1),
        .nvpost  (nvpost1),
        .vpre    (vpre1),
        .vpost   (vpost1),
        .i_post    (net7),
        .TE       (),
        .BE       ()
    );

    stdp x2 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre2),
        .nvpost  (nvpost1),
        .vpre    (vpre2),
        .vpost   (vpost1),
        .i_post    (net7),
        .TE       (),
        .BE       ()
    );

    stdp x3 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre3),
        .nvpost  (nvpost1),
        .vpre    (vpre3),
        .vpost   (vpost1),
        .i_post    (net7),
        .TE       (),
        .BE       ()
    );

    stdp x4 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre4),
        .nvpost  (nvpost1),
        .vpre    (vpre4),
        .vpost   (vpost1),
        .i_post    (net7),
        .TE       (),
        .BE       ()
    );

    stdp x5 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre1),
        .nvpost  (nvpost2),
        .vpre    (vpre1),
        .vpost   (vpost2),
        .i_post    (net8),
        .TE       (),
        .BE       ()
    );

    stdp x6 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre2),
        .nvpost  (nvpost2),
        .vpre    (vpre2),
        .vpost   (vpost2),
        .i_post    (net8),
        .TE       (),
        .BE       ()
    );

    stdp x7 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre3),
        .nvpost  (nvpost2),
        .vpre    (vpre3),
        .vpost   (vpost2),
        .i_post    (net8),
        .TE       (),
        .BE       ()
    );

    stdp x8 (
        .vdd    (vdd),
        .vss    (vss),
        .nvpre   (nvpre4),
        .nvpost  (nvpost2),
        .vpre    (vpre4),
        .vpost   (vpost2),
        .i_post    (net8),
        .TE       (),
        .BE       ()
    );

    current_limit x9 (
        .vdd      (vdd),
        .vss      (vss),
        .i_sum    (net7),
        .ifwd     (i_post1)
    );

    current_limit x10 (
        .vdd      (vdd),
        .vss      (vss),
        .i_sum    (net8),
        .ifwd     (i_post2)
    );

endmodule
