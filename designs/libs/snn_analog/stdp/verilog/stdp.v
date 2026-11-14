module stdp (
    inout  vdd,      // alimentacion
    inout  vss,      // tierra
    input  nvpre,    // pre-sinaptico negado
    input  nvpost,   // post-sinaptico negado
    input  vpre,     // pre-sinaptico
    input  vpost,    // post-sinaptico
    output i_post,    // corriente de salida
    inout  TE,
    inout  BE
);

endmodule
