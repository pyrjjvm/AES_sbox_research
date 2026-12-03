// Code your design here




module aes_round (
    input  logic [127:0] state_in,
    input  logic [127:0] round_key,
    output logic [127:0] state_out
);
  
  	logic [127:0] subbytes_out;
  	logic [127:0] shiftrows_out;
 	logic [127:0] mixcols_out;

  aes_subbytes round_subbytes (
    .state_in(state_in),
    .state_out(subbytes_out)
  );
  
  aes_shift_rows round_shift_rows (
    .state_in(subbytes_out),
    .state_out(shiftrows_out)
  );
  
  aes_mix_columns round_mix_columns (
    .state_in(shiftrows_out),
    .state_out(mixcols_out)
  );
  
  aes_add_round_key round_add_round_key (
    .state_in(mixcols_out),
    .round_key(round_key),
    .state_out(state_out)
  );



endmodule