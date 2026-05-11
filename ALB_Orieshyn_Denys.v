module ALB (
    input [3:0] R,
    input [3:0] S,
    input CI,
    input [2:0] H, // h2 h3 h1
    input [1:0] I, // I4 I3
    output reg [3:0] Y,
    output reg [3:0] Y_norm,
    output reg CO,
    output reg VO,
    output reg NO,
    output reg ZO
);

// Результати всіх операцій для варіанту 9
wire [3:0] xnor_res = ~(R ^ S);
wire [3:0] or_res = R | S;
wire [4:0] add_res = R + S + CI;
wire [4:0] sub_res = S - R - 1 + CI;

// Логіка вибору результату
always @(*) begin
    // за умовою h2=0, h3=0, h1=1
    if (H == 3'b001) begin
        case (I)
            2'b00: begin
                Y = xnor_res;
                CO = 0;
                VO = 0;
            end
            2'b01: begin
                Y = or_res;
                CO = 0;
                VO = 0;
            end
            2'b10: begin
                Y = add_res[3:0];
                CO = add_res[4];
                // Переповнення для додавання R+S: знаки R і S однакові, а знак результату відрізняється
                VO = (R[3] == S[3]) && (Y[3] != R[3]);
            end
            2'b11: begin
                Y = sub_res[3:0];
                CO = sub_res[4];
                // Переповнення для віднімання S-R: знаки S і R різні, а знак результату відрізняється від S
                VO = (S[3] != R[3]) && (Y[3] != S[3]);
            end
            default: begin
                Y = 4'b0000;
                CO = 0;
                VO = 0;
            end
        endcase
    end else begin
        Y = 4'b0000;
        CO = 0;
        VO = 0;
    end

    NO = Y[3];
    ZO = (Y == 4'b0000);

    // Нормалізація: зсув на один праворуч, якщо старші біти не збігаються
    if (Y[3] != Y[2])
        Y_norm = {1'b0, Y[3:1]};
    else
        Y_norm = Y;
end
endmodule