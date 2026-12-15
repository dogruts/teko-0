module next_instr #(
    parameter int ADDR_WIDTH = 32
)(
    input logic pc,
    input logic[ADDR_WIDTH-1:0] current_addr, branch_addr,
    output logic[ADDR_WIDTH-1:0] next_instruction_addr, pcplus4
);
    assign pcplus4 = current_addr + 4;

    always_comb begin
        if(pc) begin
            next_instruction_addr = pcplus4;
        end
        else begin
            next_instruction_addr = branch_addr;
        end
    end


endmodule