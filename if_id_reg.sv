module if_id_reg (
    input logic clk, rst_n, flush, stall,
    input logic[31:0] pc_curr_if, pcplus4_if, instruction_if,
    output logic[31:0] pc_curr_id, pcplus4_id, instruction_id,
    output logic pc_en
);

    always_ff @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            pc_curr_id <= '0;
            pcplus4_id <= '0;
            instruction_id <= 32'h0000_0013;
            pc_en <= 1;
        end
        else begin
            if(flush) begin
                pc_curr_id <= '0;
                pc_en <= 0;
                pcplus4_id <= '0;
                instruction_id <= 32'h0000_0013;
            end
            else begin
                if(!stall) begin
                    pc_curr_id <= pc_curr_if;
                    pcplus4_id <= pcplus4_if;
                    instruction_id <= instruction_if;
                end
                else begin
                    pc_en <= 0;
                end
            end
        end
    end
endmodule