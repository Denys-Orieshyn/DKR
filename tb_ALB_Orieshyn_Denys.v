`timescale 1ns / 1ps
module tb_ALB;
    reg [3:0] R, S;
    reg CI;
    reg [2:0] H;
    reg [1:0] I;
    wire [3:0] Y, Y_norm;
    wire CO, VO, NO, ZO;

    ALB uut (
        .R(R), .S(S), .CI(CI), .H(H), .I(I),
        .Y(Y), .Y_norm(Y_norm),
        .CO(CO), .VO(VO), .NO(NO), .ZO(ZO)
    );

    initial begin
        $display("=== ALB Test Variant 9 (H=001) ===");
        H = 3'b001; CI = 1;

        // XNOR: ~(R^S)
        R = 4'b0101; S = 4'b0011; I = 2'b00; #10;
        $display("[00] XNOR R=%b S=%b => Y=%b, Y_norm=%b | CO=%b VO=%b NO=%b ZO=%b", R, S, Y, Y_norm, CO, VO, NO, ZO);

        // OR: R|S
        R = 4'b1101; S = 4'b0111; I = 2'b01; #10;
        $display("[01] OR R=%b S=%b => Y=%b, Y_norm=%b | CO=%b VO=%b NO=%b ZO=%b", R, S, Y, Y_norm, CO, VO, NO, ZO);

        // ADD: R+S+CI
        R = 4'b0101; S = 4'b1000; I = 2'b10; #10;
        $display("[10] ADD R=%b S=%b => Y=%b, Y_norm=%b | CO=%b VO=%b NO=%b ZO=%b", R, S, Y, Y_norm, CO, VO, NO, ZO);

        // SUB: S-R-1+CI
        R = 4'b0010; S = 4'b1000; I = 2'b11; #10;
        $display("[11] SUB R=%b S=%b => Y=%b, Y_norm=%b | CO=%b VO=%b NO=%b ZO=%b", R, S, Y, Y_norm, CO, VO, NO, ZO);

        $stop;
    end
endmodule