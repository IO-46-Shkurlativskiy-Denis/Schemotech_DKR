module tb_ALB;
    // ?????? ???????
    reg [3:0] R, S;
    reg CI;
    reg [2:0] H;
    reg [1:0] I;

    // ??????? ???????
    wire [3:0] Y, Y_norm;
    wire CO, VO, NO, ZO;

    // ????????? ?????????? ??????
    ALB uut (
        .R(R), .S(S), .CI(CI), .H(H), .I(I),
        .Y(Y), .Y_norm(Y_norm),
        .CO(CO), .VO(VO), .NO(NO), .ZO(ZO)
    );

    initial begin
        $display("=== Testing ALB (Variant 4620, H=010) ===");
        
        // ???????????? ??? ????????
        H = 3'b010; 
        CI = 1;

        
        // ???? 1: OR (I=00) -> 0101 | 1000 = 1110
        R = 4'b0101; S = 4'b1000; I = 2'b00; #10;
        $display("[00] OR  | R=%b S=%b | Y=%b Y_norm=%b", R, S, Y, Y_norm);

        // ???? 2: ADD (I=01) -> 5 + 3 + 1 = 9 (1001) - ??? ??? ???? ????????????
        R = 4'b0101; S = 4'b0011; I = 2'b01; #10;
        $display("[01] ADD | R=%b S=%b | Y=%b Y_norm=%b | VO=%b", R, S, Y, Y_norm, VO);
        
        // ???? 3: AND (I=10) -> 1010 & 0111 = 0101
        R = 4'b1101; S = 4'b0111; I = 2'b10; #10;
        $display("[10] AND | ~R=%b S=%b | Y=%b Y_norm=%b", ~R, S, Y, Y_norm);
        
        // ???? 4: SUB (I=11) -> 8 - 4 - 1 + 1 = 4
        R = 4'b1000; S = 4'b0100; I = 2'b11; #10;
        $display("[11] SUB | R=%b S=%b | Y=%b Y_norm=%b | VO=%b", R, S, Y, Y_norm, VO);

        $display("=== Testing is finished ===");
        $stop;
    end
endmodule

