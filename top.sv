module top #(
    parameter int DATA_WIDTH = 32,
    parameter int ADDR_WIDTH = 32
)(
    input logic clk, rst_n,
    input logic[31:0] imem_rdata,
    input logic[31:0] dmem_rdata,
    input logic mem_read_done,
    output logic[31:0] imem_addr, dmem_addr,
    output logic[31:0] dmem_wdata,
    output logic[3:0] dmem_wstrb,
    output logic dmem_we, dmem_re
);

    logic[ADDR_WIDTH-1:0] next_instruction_addr, pcplus4;
    logic[4:0] rs1, rs2, rd;
    logic regwrite;
    logic[DATA_WIDTH-1:0] wrdata_reg, rdata1_reg, rdata2_reg;
    logic[31:0] imm_ext, pc_relative_sum;
    logic pcsrc;
    logic[1:0] lsb;
    logic[2:0] funct3;
    logic memwrite, memread;
    logic[2:0] aluop;
    logic[6:0] funct7;
    logic branch, jump;
    logic auipc, lui;
    logic[31:0] alu_result;
    logic[6:0] opcode;
    logic[1:0] forwarda_sel, forwardb_sel;
    logic[31:0] resultw_mem;
    logic[31:0] forwarda_out, forwardb_out;
    logic[2:0] instype;
    logic[1:0] memtoreg;
    logic alusrcb;
    logic[31:0] srcb;
    logic flush_id, flush_ex, stall;
    logic[31:0] pc_curr_id, pcplus4_id, instruction_id;
    logic[2:0] aluop_ex;
    logic[6:0] funct7_ex;
    logic alusrcb_ex, branch_ex, jump_ex, auipc_ex, lui_ex;
    logic[31:0] rs1_ex, rs2_ex , imm_ex, pc_ex, pcplus4_ex;
    logic memwrite_ex, memread_ex, regwrite_ex;
    logic[1:0] memtoreg_ex;
    logic[2:0] funct3_ex;
    logic[4:0] rs1_addr_ex, rs2_addr_ex, rd_addr_ex;
    logic[31:0] alu_result_mem, wdata_mem, pcplus4_mem;
    logic[4:0] rd_addr_mem;
    logic memwrite_mem, memread_mem, regwrite_mem;
    logic[2:0] funct3_mem;
    logic[1:0] memtoreg_mem;
    logic[1:0] memtoreg_wb;
    logic[31:0] alu_result_wb, pcplus4_wb;
    logic[4:0] rd_addr_wb;
    logic regwrite_wb;
    logic[31:0] mem_waddr, mem_raddr;
    logic[31:0] wb_data, mem_rdata_wb, mem_rdata_mem;

    assign funct3 = instruction_id[14:12];
    assign funct7 = instruction_id[31:25];
    assign opcode = instruction_id[6:0];
    assign lsb = alu_result_mem[1:0];
    assign rs1 = instruction_id[19:15];
    assign rs2 = instruction_id[24:20];
    assign rd = instruction_id[11:7];


    assign dmem_we = memwrite_mem;
    assign dmem_re = memread_mem;

    pc #(
        .INSTR_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) program_counter (
        .clk(clk),
        .rst_n(rst_n),
        .pc_en(pc_en),
        .next_instruction_addr(next_instruction_addr),
        .current_instruction_addr(imem_addr)
    );

    if_id_reg ifid (
        .clk(clk),
        .rst_n(rst_n),
        .flush(flush_id),
        .stall(stall),
        .pc_curr_if(imem_addr),
        .pcplus4_if(pcplus4),
        .instruction_if(imem_rdata),
        .pc_curr_id(pc_curr_id),
        .pcplus4_id(pcplus4_id),
        .instruction_id(instruction_id),
        .pc_en(pc_en)
    );

    id_ex_reg idex (
        .clk(clk),
        .rst_n(rst_n),
        .flush(flush_ex),
        .aluop_id(aluop),
        .branch_id(branch),
        .jump_id(jump),
        .auipc_id(auipc),
        .lui_id(lui),
        .memwrite_id(memwrite),
        .memread_id(memread),
        .memtoreg_id(memtoreg),
        .funct3_id(funct3),
        .alusrcb_id(alusrcb),
        .funct7_id(funct7),
        .rs1_id(rdata1_reg),
        .rs2_id(rdata2_reg),
        .imm_id(imm_ext),
        .pc_id(pc_curr_id),
        .pcplus4_id(pcplus4_id),
        .rs1_addr_id(rs1),
        .rs2_addr_id(rs2),
        .rd_addr_id(rd),
        .regwrite_id(regwrite),
        .aluop_ex(aluop_ex),
        .funct7_ex(funct7_ex),
        .alusrcb_ex(alusrcb_ex),
        .branch_ex(branch_ex),
        .jump_ex(jump_ex),
        .auipc_ex(auipc_ex),
        .lui_ex(lui_ex),
        .rs1_ex(rs1_ex),
        .rs2_ex(rs2_ex),
        .imm_ex(imm_ex),
        .pc_ex(pc_ex),
        .pcplus4_ex(pcplus4_ex),
        .memwrite_ex(memwrite_ex),
        .memread_ex(memread_ex),
        .memtoreg_ex(memtoreg_ex),
        .funct3_ex(funct3_ex),
        .regwrite_ex(regwrite_ex),
        .rs1_addr_ex(rs1_addr_ex),
        .rs2_addr_ex(rs2_addr_ex),
        .rd_addr_ex(rd_addr_ex)
    );

    ex_mem_reg exmem (
        .clk(clk),
        .rst_n(rst_n),
        .alu_result_ex(alu_result),
        .wdata_ex(rs2_ex),
        .pcplus4_ex(pcplus4_ex),
        .memwrite_ex(memwrite_ex),
        .memread_ex(memread_ex),
        .funct3_ex(funct3_ex),
        .memtoreg_ex(memtoreg_ex),
        .regwrite_ex(regwrite_ex),
        .alu_result_mem(alu_result_mem),
        .wdata_mem(wdata_mem),
        .pcplus4_mem(pcplus4_mem),
        .rd_addr_mem(rd_addr_mem),
        .rd_addr_ex(rd_addr_ex),
        .memwrite_mem(memwrite_mem),
        .memread_mem(memread_mem),
        .funct3_mem(funct3_mem),
        .memtoreg_mem(memtoreg_mem),
        .regwrite_mem(regwrite_mem)
    );

    mem_wb_reg memwb (
        .clk(clk),
        .rst_n(rst_n),
        .memtoreg_mem(memtoreg_mem),
        .alu_result_mem(alu_result_mem),
        .mem_rdata_mem(mem_rdata_mem),
        .pcplus4_mem(pcplus4_mem),
        .rd_addr_mem(rd_addr_mem),
        .regwrite_mem(regwrite_mem),
        .memtoreg_wb(memtoreg_wb),
        .alu_result_wb(alu_result_wb),
        .mem_rdata_wb(mem_rdata_wb),
        .pcplus4_wb(pcplus4_wb),
        .rd_addr_wb(rd_addr_wb),
        .regwrite_wb(regwrite_wb)
    );


    always_comb begin 
        case(memtoreg_wb) 
            2'b00: wb_data = alu_result_wb;
            2'b01: wb_data = mem_rdata_wb;
            2'b10: wb_data = pcplus4_wb;
            default: wb_data = alu_result_wb;
        endcase
    end

    register_file #(
        .DATA_WIDTH(DATA_WIDTH)
    ) regfile (
        .clk(clk),
        .rst_n(rst_n),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd_addr_wb),
        .wren(regwrite_wb),
        .wrdata(wb_data),
        .data1(rdata1_reg),
        .data2(rdata2_reg)
    );

    pcrelative pcrel (
        .imm(imm_ex),
        .pc_curr(pc_ex),
        .sum(pc_relative_sum)
    );

    next_instr #(
        .ADDR_WIDTH(ADDR_WIDTH)
    ) next_logic (
        .pc(pcsrc),
        .current_addr(imem_addr),
        .branch_addr(pc_relative_sum),
        .next_instruction_addr(next_instruction_addr),
        .pcplus4(pcplus4)
    );

    forward_mux forward_a (
        .sel(forwarda_sel),
        .rs(rs1_ex),
        .aluresult_prev(alu_result),
        .resultw_prev2(alu_result_mem),
        .out(forwarda_out)
    );

    forward_mux forward_b (
        .sel(forwardb_sel),
        .rs(rs2_ex),
        .aluresult_prev(alu_result),
        .resultw_prev2(alu_result_mem),
        .out(forwardb_out)
    );

    alu #(
        .DATA_WIDTH(DATA_WIDTH)
    ) al_u (
        .aluop(aluop_ex),
        .funct3(funct3_ex),
        .funct7(funct7_ex),
        .branch(branch_ex),
        .jump(jump_ex),
        .srca(forwarda_out),
        .srcb(srcb),
        .auipc(auipc_ex),
        .lui(lui_ex),
        .result(alu_result),
        .pc(pcsrc)
    );

    decoder decode (
        .opcode(opcode),
        .aluop(aluop),
        .instype(instype),
        .memwrite(memwrite),
        .memread(memread),
        .regwrite(regwrite),
        .memtoreg(memtoreg),
        .alusrcb(alusrcb),
        .jump(jump),
        .branch(branch),
        .auipc(auipc),
        .lui(lui),
        .halt(halt)
    );

    alu_srcb_mux srcb_mux (
        .alusrcb(alusrcb_ex),
        .rs2(forwardb_out),
        .imm_ext(imm_ex),
        .out(srcb)
    );

    imm_gen #(
        .DATA_WIDTH(DATA_WIDTH)
    ) imm_extend (
        .instr(instruction_id),
        .instype(instype),
        .immout(imm_ext)
    );

    mem_decoder memdecode (
        .lsb(lsb),
        .funct3(funct3_mem),
        .mem_write(memwrite_mem),
        .mem_read(memread_mem),
        .mem_read_done(mem_read_done),
        .rs2(wdata_mem),
        .mem_rdata(dmem_rdata),
        .alu_result(alu_result_mem),
        .wstrb(dmem_wstrb),
        .mem_wdata(dmem_wdata),
        .wb_data(mem_rdata_mem),
        .mem_waddr(mem_waddr),
        .mem_raddr(mem_raddr)
    );

    always_comb begin
        if(memread_mem) dmem_addr = mem_raddr;
        else if(memwrite_mem) dmem_addr = mem_waddr;
        else dmem_addr = '0;
    end
    

    forward_unit forward (
        .rs1_ex(rs1_addr_ex),
        .rs2_ex(rs2_addr_ex),
        .rd_mem(rd_addr_mem),
        .rd_wb(rd_addr_wb),
        .regwrite_ex(regwrite_ex),
        .sel_a(forwarda_sel),
        .sel_b(forwardb_sel)
    );

    hazard_detection hazard (
        .rs1_id(rs1),
        .rs2_id(rs2),
        .rd_ex(rd_addr_ex),
        .branch(branch_ex),
        .jump(jump_ex),
        .stall_id(stall),
        .flush_ex(flush_ex),
        .flush_id(flush_id)
    );




endmodule
