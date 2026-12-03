
module aes_subbytes (
    input  logic [127:0] state_in,
    output logic [127:0] state_out
);
    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : sbox_loop
 
            sbox_bp u_sbox (
                .sbox_in ( state_in[(i*8)+7 : i*8] ),
                .sbox_out( state_out[(i*8)+7 : i*8] )
            );
        end
    endgenerate
endmodule

