module aes_head (
    input logic clk,
    input logic rst,
    input logic s_axis_tvalid,
    input logic m_axis_tready,
    output logic s_axis_tready,
    output logic m_axis_tvalid,
    input  logic [127:0] plaintext,
    input  logic [127:0] master_key,
    output logic stall_key_exp,
    output logic [127:0] data_out
    
);
    
    
    logic [10:0][127:0] round_keys;
    logic [9:0][127:0] round_out;
    logic buffer_full, buffer_empty, buffer_almost, FIFO_ready;
  	logic [127:0] rnd0_out, rnd1_out, rnd2_out, rnd3_out, rnd4_out,  rnd5_out,  rnd6_out,  rnd7_out,  rnd8_out,  rnd9_out, ciphertext, data_toFIFO;
  	logic rdy1, rdy2, rdy3, rdy4, rdy5, rdy6, rdy7, rdy8, rdy9, rdy10;
  	
  	//OOC Buffered Clock - remove later
  	
  	
  	FIFO skid_buffer (
                .clk(clk),
                .rst(rst),
                .s_axis_tvalid(rdy10),
                .m_axis_tready(m_axis_tready),
                .data_in(data_toFIFO),
                .m_axis_tvalid(m_axis_tvalid),
                .s_axis_tready(FIFO_ready),
                .data_out(data_out),
                .almost_full(buffer_almost),
                .full(buffer_full),
                .empty(buffer_empty)
            );
            
  	assign s_axis_tready = FIFO_ready;
  	assign stall_key_exp = !FIFO_ready;
  	
            aes_key_expansion key_exp (
              .clk(clk),
              .rst(rst),
              .stall(stall_key_exp),
              .master_key( master_key),
              .round_keys(round_keys)
            );
          
            aes_add_round_key add_rnd_key (
              .state_in(plaintext),
              .round_key(master_key),
              .state_out(round_out[0])
            );
          
            aes_round rnd1 (
              .state_in(rnd0_out),
              .round_key( round_keys[1]),
              .state_out(round_out[1])
            );
            
            aes_round rnd2 (
              .state_in(rnd1_out),
              .round_key( round_keys[2]),
              .state_out(round_out[2])
            );
            
            aes_round rnd3 (
              .state_in(rnd2_out),
              .round_key( round_keys[3]),
              .state_out(round_out[3])
            );
            
            aes_round rnd4 (
              .state_in(rnd3_out),
              .round_key( round_keys[4]),
              .state_out(round_out[4])
            );
            
            aes_round rnd5 (
              .state_in(rnd4_out),
              .round_key( round_keys[5]),
              .state_out(round_out[5])
            );
            
            aes_round rnd6 (
              .state_in(rnd5_out),
              .round_key( round_keys[6]),
              .state_out(round_out[6])
            );
          
            aes_round rnd7 (
              .state_in(rnd6_out),
              .round_key( round_keys[7]),
              .state_out(round_out[7])
            );
            
            aes_round rnd8 (
              .state_in(rnd7_out),
              .round_key( round_keys[8]),
              .state_out(round_out[8])
            );
          
            aes_round rnd9 (
              .state_in(rnd8_out),
              .round_key( round_keys[9]),
              .state_out(round_out[9])
            );
          
            aes_round_last rnd10 (
              .state_in(rnd9_out),
              .round_key( round_keys[10]),
              .state_out(ciphertext)
            );
                        
    always @(posedge clk) begin
        if (rst) begin
        //Don't reset combinational wires here
            //for ( int i = 0; i < 10; i++) begin
            //    round_out[i] <= 0; 
            //end            
            rdy1 <= s_axis_tvalid;
            rdy2 <= 0;
            rdy3 <= 0;
            rdy4 <= 0;
            rdy5 <= 0;
            rdy6 <= 0;
            rdy7 <= 0;
            rdy8 <= 0;
            rdy9 <= 0;
            rdy10 <= 0;
            
            rnd0_out <= 0;
            rnd1_out <= 0;
            rnd2_out <= 0;
            rnd3_out <= 0;
            rnd4_out <= 0;
            rnd5_out <= 0;
            rnd6_out <= 0;
            rnd7_out <= 0;
            rnd8_out <= 0;
            rnd9_out <= 0;
            
        end
            
        else if (m_axis_tready && s_axis_tvalid && s_axis_tready && m_axis_tvalid) begin
                rnd0_out <= round_out[0];
                rnd1_out <= round_out[1];
                rnd2_out <= round_out[2];
                rnd3_out <= round_out[3];
                rnd4_out <= round_out[4];
                rnd5_out <= round_out[5];
                rnd6_out <= round_out[6];
                rnd7_out <= round_out[7];
                rnd8_out <= round_out[8];
                rnd9_out <= round_out[9];
                data_toFIFO <= ciphertext; 
             
            end
            
            else if (s_axis_tready && s_axis_tvalid) begin
                rnd0_out <= round_out[0];
                rnd1_out <= round_out[1];
                rnd2_out <= round_out[2];
                rnd3_out <= round_out[3];
                rnd4_out <= round_out[4];
                rnd5_out <= round_out[5];
                rnd6_out <= round_out[6];
                rnd7_out <= round_out[7];
                rnd8_out <= round_out[8];
                rnd9_out <= round_out[9];
            
            end
            
            else if (m_axis_tready && m_axis_tvalid) begin
                data_toFIFO <= ciphertext;
            
            end
            
            rdy1 <= s_axis_tvalid;
            rdy2 <= rdy1;
            rdy3 <= rdy2;
            rdy4 <= rdy3;
            rdy5 <= rdy4;
            rdy6 <= rdy5;
            rdy7 <= rdy6;
            rdy8 <= rdy7;
            rdy9 <= rdy8;
            rdy10 <= rdy9;
      
    end
    
endmodule