module imm_gen #(
    parameter int DATA_WIDTH = 32
)(
    input logic[31:0] instr,
    input logic[2:0] instype,
    output logic[DATA_WIDTH-1:0] immout
);

    localparam int FILLBITS = DATA_WIDTH - 32;


    always_comb begin
        case(instype) 
            //r-type
            3'b001: immout = {{20{instr[31]}}, instr[31:20]};
            //s-type
            3'b010: immout = {{20{instr[31]}}, instr[31:25], instr[11:7]};
            //b-type
            3'b011: immout = {{19{instr[31]}}, instr[31], instr[7], instr[11:8], instr[30:25], 1'b0};
            //u-type
            3'b100: immout = {instr[31:12], 12'b0};
            //j-type
            3'b101: immout = {{11{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};
            default: immout = 32'd0;

        endcase
    end

endmodule