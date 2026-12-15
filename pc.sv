module pc #(
    parameter int INSTR_WIDTH = 32,
    parameter int ADDR_WIDTH = 32
)(
    input logic clk, rst_n, pc_en,
    input logic[ADDR_WIDTH-1:0] next_instruction_addr,
    output logic[ADDR_WIDTH-1:0] current_instruction_addr
);


    always_ff @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            current_instruction_addr <= '0;
        end
        else if(pc_en) begin
            current_instruction_addr <= next_instruction_addr;
        end

    end




endmodule