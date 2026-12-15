module id_ex_reg (
    input logic clk, rst_n, flush,
    input logic[2:0] aluop_id,
    input logic branch_id, jump_id, auipc_id, lui_id,
    input logic memwrite_id, memread_id,
    input logic[1:0] memtoreg_id,
    input logic[2:0] funct3_id,
    input logic alusrcb_id,
    input logic[6:0] funct7_id,
    input logic[31:0] rs1_id, rs2_id, imm_id, pc_id, pcplus4_id,
    input logic[4:0] rs1_addr_id, rs2_addr_id, rd_addr_id,
    input logic regwrite_id,
    output logic[2:0] aluop_ex,
    output logic[6:0] funct7_ex,
    output logic alusrcb_ex,
    output logic branch_ex, jump_ex, auipc_ex, lui_ex,
    output logic[31:0] rs1_ex, rs2_ex, imm_ex, pc_ex, pcplus4_ex,
    output logic memwrite_ex, memread_ex,
    output logic[1:0] memtoreg_ex,
    output logic[2:0] funct3_ex,
    output logic regwrite_ex,
    output logic[4:0] rs1_addr_ex, rs2_addr_ex, rd_addr_ex
);


    always_ff @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            {aluop_ex, funct7_ex, alusrcb_ex, branch_ex, jump_ex, auipc_ex, lui_ex} <= '0;
            {rs1_ex, rs2_ex, imm_ex, pc_ex, pcplus4_ex, memwrite_ex, memread_ex, memtoreg_ex} <= '0;
            {funct3_ex, regwrite_ex, rs1_addr_ex, rs2_addr_ex, rd_addr_ex} <= '0;
        end
        else begin
            if(flush) begin
            {aluop_ex, funct7_ex, alusrcb_ex, branch_ex, jump_ex, auipc_ex, lui_ex} <= '0;
            {rs1_ex, rs2_ex, imm_ex, pc_ex, pcplus4_ex, memwrite_ex, memread_ex, memtoreg_ex} <= '0;
            {funct3_ex, regwrite_ex, rs1_addr_ex, rs2_addr_ex, rd_addr_ex} <= '0;
            end
            else begin
            {aluop_ex, funct7_ex, alusrcb_ex, branch_ex, jump_ex, auipc_ex, lui_ex} <= {aluop_id, funct7_id,
         alusrcb_id, branch_id, jump_id, auipc_id, lui_id};
            {rs1_ex, rs2_ex, imm_ex, pc_ex, pcplus4_ex, memwrite_ex, memread_ex, memtoreg_ex} <= {rs1_id, rs2_id,
         imm_id, pc_id, pcplus4_id, memwrite_id, memread_id, memtoreg_id};
            {funct3_ex, regwrite_ex, rs1_addr_ex, rs2_addr_ex, rd_addr_ex} <= {funct3_id, 
        regwrite_id, rs1_addr_id, rs2_addr_id, rd_addr_id};
            end
        end
    end


endmodule