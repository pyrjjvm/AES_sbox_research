module aes_key_expansion (
    input logic clk,
    input logic rst,
    input logic stall,
    input logic [127:0] master_key,
    output logic [10:0][127:0] round_keys
);
  
    assign round_keys[0] = master_key;
    
    logic [127:0] dff1, dff2, dff3, dff4, dff5, dff6, dff7, dff8, dff9, key10;
    
        aes_key_round roundkey_1 (
            .key_in ( master_key ),
          .rcon( 8'h01 ),
            .key_out( dff1)
            );
        
            
        aes_key_round roundkey_2 (
            .key_in ( round_keys[1] ),
          .rcon( 8'h02  ),
            .key_out( dff2)
            );
      
        aes_key_round roundkey_3 (
            .key_in ( round_keys[2] ),
          .rcon( 8'h04  ),
            .key_out( dff3)
            );
     
        aes_key_round roundkey_4 (
          .key_in ( round_keys[3] ),
          .rcon( 8'h08  ),
          .key_out( dff4)
              );
    
        aes_key_round roundkey_5 (
          .key_in ( round_keys[4] ),
          .rcon( 8'h10  ),
          .key_out( dff5)
              );
    
        aes_key_round roundkey_6 (
          .key_in ( round_keys[5] ),
          .rcon( 8'h20  ),
          .key_out( dff6)
              );
    
        aes_key_round roundkey_7 (
          .key_in ( round_keys[6] ),
          .rcon( 8'h40  ),
          .key_out( dff7)
              );
    
        aes_key_round roundkey_8 (
          .key_in ( round_keys[7] ),
          .rcon( 8'h80  ),
          .key_out( dff8)
              );
    
        aes_key_round roundkey_9 (
          .key_in ( round_keys[8] ),
          .rcon( 8'h1B  ),
          .key_out( dff9)
              );
      
        aes_key_round roundkey_10 (
          .key_in ( round_keys[9] ),
          .rcon( 8'h36  ),
          .key_out( key10)
              );

        
        always @(posedge clk) begin
        
            if (rst) begin
                           
                for ( int i = 1; i < 11; i++) begin
                    round_keys[i] <= 0; 
                    
                end      
            end
            
            else if ( !stall) begin
            
                round_keys[1] <= dff1;
                round_keys[2] <= dff2;
                round_keys[3] <= dff3;
                round_keys[4] <= dff4;
                round_keys[5] <= dff5;
                round_keys[6] <= dff6;
                round_keys[7] <= dff7;
                round_keys[8] <= dff8;      
                round_keys[9] <= dff9;
                round_keys[10] <= key10;
            end
        end
endmodule
