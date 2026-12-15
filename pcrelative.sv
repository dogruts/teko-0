module pcrelative (
    input logic[31:0] imm, pc_curr,
    output logic[31:0] sum
);

    assign sum = pc_curr + (imm << 1);


endmodule