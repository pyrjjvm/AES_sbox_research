module aes_mix_columns (
    input  logic [127:0] state_in,
    output logic [127:0] state_out
);

    function automatic logic [7:0] xtime(input logic [7:0] b);
        return (b[7] == 1) ? ((b << 1) ^ 8'h1B) : (b << 1);
    endfunction


    logic [7:0] in_matrix  [0:3][0:3];
    logic [7:0] out_matrix [0:3][0:3];

    always_comb begin
        // Column 0
        in_matrix[0][0] = state_in[127:120];
        in_matrix[1][0] = state_in[119:112];
        in_matrix[2][0] = state_in[111:104];
        in_matrix[3][0] = state_in[103:96];

        // Column 1 
        in_matrix[0][1] = state_in[95:88];
        in_matrix[1][1] = state_in[87:80];
        in_matrix[2][1] = state_in[79:72];
        in_matrix[3][1] = state_in[71:64];

        // Column 2
        in_matrix[0][2] = state_in[63:56];
        in_matrix[1][2] = state_in[55:48];
        in_matrix[2][2] = state_in[47:40];
        in_matrix[3][2] = state_in[39:32];

        // Column 3
        in_matrix[0][3] = state_in[31:24];
        in_matrix[1][3] = state_in[23:16];
        in_matrix[2][3] = state_in[15:8];
        in_matrix[3][3] = state_in[7:0];
    end


    always_comb begin
        // --- COLUMN 0 ---
        out_matrix[0][0] = xtime(in_matrix[0][0]) ^ (xtime(in_matrix[1][0]) ^ in_matrix[1][0]) ^ in_matrix[2][0] ^ in_matrix[3][0];
        out_matrix[1][0] = in_matrix[0][0] ^ xtime(in_matrix[1][0]) ^ (xtime(in_matrix[2][0]) ^ in_matrix[2][0]) ^ in_matrix[3][0];
        out_matrix[2][0] = in_matrix[0][0] ^ in_matrix[1][0] ^ xtime(in_matrix[2][0]) ^ (xtime(in_matrix[3][0]) ^ in_matrix[3][0]);
        out_matrix[3][0] = (xtime(in_matrix[0][0]) ^ in_matrix[0][0]) ^ in_matrix[1][0] ^ in_matrix[2][0] ^ xtime(in_matrix[3][0]);

        // --- COLUMN 1 ---
        out_matrix[0][1] = xtime(in_matrix[0][1]) ^ (xtime(in_matrix[1][1]) ^ in_matrix[1][1]) ^ in_matrix[2][1] ^ in_matrix[3][1];
        out_matrix[1][1] = in_matrix[0][1] ^ xtime(in_matrix[1][1]) ^ (xtime(in_matrix[2][1]) ^ in_matrix[2][1]) ^ in_matrix[3][1];
        out_matrix[2][1] = in_matrix[0][1] ^ in_matrix[1][1] ^ xtime(in_matrix[2][1]) ^ (xtime(in_matrix[3][1]) ^ in_matrix[3][1]);
        out_matrix[3][1] = (xtime(in_matrix[0][1]) ^ in_matrix[0][1]) ^ in_matrix[1][1] ^ in_matrix[2][1] ^ xtime(in_matrix[3][1]);

        // --- COLUMN 2 ---
        out_matrix[0][2] = xtime(in_matrix[0][2]) ^ (xtime(in_matrix[1][2]) ^ in_matrix[1][2]) ^ in_matrix[2][2] ^ in_matrix[3][2];
        out_matrix[1][2] = in_matrix[0][2] ^ xtime(in_matrix[1][2]) ^ (xtime(in_matrix[2][2]) ^ in_matrix[2][2]) ^ in_matrix[3][2];
        out_matrix[2][2] = in_matrix[0][2] ^ in_matrix[1][2] ^ xtime(in_matrix[2][2]) ^ (xtime(in_matrix[3][2]) ^ in_matrix[3][2]);
        out_matrix[3][2] = (xtime(in_matrix[0][2]) ^ in_matrix[0][2]) ^ in_matrix[1][2] ^ in_matrix[2][2] ^ xtime(in_matrix[3][2]);

        // --- COLUMN 3 ---
        out_matrix[0][3] = xtime(in_matrix[0][3]) ^ (xtime(in_matrix[1][3]) ^ in_matrix[1][3]) ^ in_matrix[2][3] ^ in_matrix[3][3];
        out_matrix[1][3] = in_matrix[0][3] ^ xtime(in_matrix[1][3]) ^ (xtime(in_matrix[2][3]) ^ in_matrix[2][3]) ^ in_matrix[3][3];
        out_matrix[2][3] = in_matrix[0][3] ^ in_matrix[1][3] ^ xtime(in_matrix[2][3]) ^ (xtime(in_matrix[3][3]) ^ in_matrix[3][3]);
        out_matrix[3][3] = (xtime(in_matrix[0][3]) ^ in_matrix[0][3]) ^ in_matrix[1][3] ^ in_matrix[2][3] ^ xtime(in_matrix[3][3]);
    end

    assign state_out = {
        out_matrix[0][0], out_matrix[1][0], out_matrix[2][0], out_matrix[3][0],
        out_matrix[0][1], out_matrix[1][1], out_matrix[2][1], out_matrix[3][1],
        out_matrix[0][2], out_matrix[1][2], out_matrix[2][2], out_matrix[3][2],
        out_matrix[0][3], out_matrix[1][3], out_matrix[2][3], out_matrix[3][3]
    };

endmodule