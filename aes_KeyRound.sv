
module aes_key_round (
    input clk, rst,
    input  logic [127:0] key_in,
    input  logic [7:0]   rcon,      
    output logic [127:0] key_out
);

    
  	
    wire [31:0] w0, w0_new, w1, w2, w3, w1_new, w2_new, w3_new, w3_rot, w3_sub, rcon_new;
  	wire [7:0] b0, b1, b2, b3;
  
  	assign w0 = key_in [127:96];
  	assign w1 = key_in [95:64];
    assign w2 = key_in[63:32];
    assign w3 = key_in[31:0];
  
  assign w3_rot = { w3[23:0], w3[31:24]};
      
    sbox_bp byte1 (
      .clk(clk),
      .rst(rst),
      .sbox_in( w3_rot[31:24]),
      .sbox_out(b0)
    );
                 
    sbox_bp byte2 (
      .clk(clk),
      .rst(rst),
      .sbox_in( w3_rot[23:16]),
      .sbox_out(b1)
    );
                 
   	sbox_bp byte3 (
   	  .clk(clk),
      .rst(rst),
      .sbox_in( w3_rot[15:8]),
      .sbox_out(b2)
    );
                 
	sbox_bp byte4 (
      .clk(clk),
      .rst(rst),
      .sbox_in( w3_rot[7:0]),
      .sbox_out(b3)
    );
    
    assign w3_sub = { b0, b1, b2, b3};
                 
    assign rcon_new = {rcon, 24'h000000};
    assign w0_new = w0^w3_sub^rcon_new;
  	assign w1_new = w1^w0_new;
  	assign w2_new = w2^w1_new;
  	assign w3_new = w3^w2_new;
  
  	assign key_out = { w0_new, w1_new, w2_new, w3_new};
  
endmodule