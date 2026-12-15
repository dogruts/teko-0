module ex_mem_reg (
    input logic clk, rst_n,
    input logic[31:0] alu_result_ex, wdata_ex, pcplus4_ex,
    input logic[4:0] rd_addr_ex,
    input logic memwrite_ex, memread_ex,
    input logic[2:0] funct3_ex,
    input logic[1:0] memtoreg_ex,
    input logic regwrite_ex,
    output logic[31:0] alu_result_mem, wdata_mem, pcplus4_mem,
    output logic[4:0] rd_addr_mem,
    output logic memwrite_mem, memread_mem,
    output logic[2:0] funct3_mem,
    output logic[1:0] memtoreg_mem,
    output logic regwrite_mem
);


always_ff @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        {alu_result_mem, wdata_mem, pcplus4_mem, rd_addr_mem, memwrite_mem, memread_mem} <= '0;
        {funct3_mem, memtoreg_mem, regwrite_mem} <= '0;
    end
    else begin
        {alu_result_mem, wdata_mem, pcplus4_mem, rd_addr_mem, memwrite_mem, memread_mem} <= {alu_result_ex, 
    wdata_ex, pcplus4_ex, rd_addr_ex, memwrite_ex, memread_ex};
        {funct3_mem, memtoreg_mem, regwrite_mem} <= {funct3_ex, memtoreg_ex, regwrite_ex};
    end
end




endmodule