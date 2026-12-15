module mem_wb_reg (
    input logic clk, rst_n,
    input logic[1:0] memtoreg_mem,
    input logic[31:0] alu_result_mem, pcplus4_mem, mem_rdata_mem,
    input logic[4:0] rd_addr_mem,
    input logic regwrite_mem,
    output logic[1:0] memtoreg_wb,
    output logic[31:0] alu_result_wb, pcplus4_wb, mem_rdata_wb,
    output logic[4:0] rd_addr_wb,
    output logic regwrite_wb
);

    always_ff @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            {memtoreg_wb, alu_result_wb, pcplus4_wb, rd_addr_wb, regwrite_wb, mem_rdata_wb} <= '0;
        end
        else begin
            {memtoreg_wb, alu_result_wb, pcplus4_wb, rd_addr_wb, regwrite_wb, mem_rdata_wb} <= {memtoreg_mem, alu_result_mem, 
        pcplus4_mem, rd_addr_mem, regwrite_mem, mem_rdata_mem};
        end
    end
    
    


endmodule