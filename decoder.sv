module decoder (
    input  logic [6:0] opcode,
    output logic [2:0] aluop,
    output logic [2:0] instype,   // 000:R, 001:I, 010:S, 011:B, 100:U, 101:J
    output logic       memwrite,
    output logic       memread,
    output logic       regwrite,
    output logic[1:0]       memtoreg,
    output logic       alusrcb,
    output logic       jump,
    output logic       branch,
    output logic       auipc, 
    output logic       lui,
    output logic       halt       // ecall
);

    always_comb begin
        memwrite = 1'b0;
        aluop    = 3'b000;
        memread  = 1'b0;
        regwrite = 2'b00;
        memtoreg = 2'b00;
        alusrcb   = 1'b0;
        instype  = 3'b000;
        jump     = 1'b0;
        branch   = 1'b0;
        auipc    = 1'b0;
        lui      = 1'b0;
        halt     = 1'b0;

            case (opcode)
                // I-Type ALU (addi, andi, ori, xori, slti, slli, srli, srai)
                7'b0010011: begin
                    alusrcb   = 1'b1;
                    regwrite = 1'b1;
                    instype  = 3'b001;
                    aluop    = 3'b010;
                end

                // R-Type ALU (add, sub, and, or, xor, slt, sll, srl, sra)
                7'b0110011: begin
                    alusrcb   = 1'b0;
                    regwrite = 1'b1;
                    instype  = 3'b000;
                    aluop    = 3'b010;
                end

                // Load (lb, lh, lw, lbu, lhu) -> I-Type
                7'b0000011: begin
                    alusrcb   = 1'b1;
                    regwrite = 1'b1;
                    instype  = 3'b001;
                    aluop    = 3'b001; 
                    memread  = 1'b1;
                    memtoreg = 2'b01;
                end

                // Store (sb, sh, sw) -> S-Type
                7'b0100011: begin
                    alusrcb   = 1'b1; 
                    regwrite = 1'b0;
                    instype  = 3'b010;
                    aluop    = 3'b001; 
                    memwrite = 1'b1;
                end

                // Branch (beq, bne, blt, bge, bltu, bgeu) -> B-Type
                7'b1100011: begin
                    alusrcb   = 1'b0; 
                    instype  = 3'b011;
                    aluop    = 3'b011; 
                    branch   = 1'b1;
                end

                // JAL -> J-Type
                7'b1101111: begin
                    regwrite = 1'b1;  
                    instype  = 3'b101;
                    jump     = 1'b1;
                    memtoreg = 2'b10;
                    aluop = 3'b101;
                end

                // JALR -> I-Type
                7'b1100111: begin
                    alusrcb   = 1'b1; 
                    regwrite = 1'b1; 
                    instype  = 3'b001;
                    aluop    = 3'b101; 
                    jump     = 1'b1;
                    memtoreg = 2'b10;
                end

                // AUIPC -> U-Type
                7'b0010111: begin
                    regwrite = 1'b1;  
                    instype  = 3'b100;
                    auipc    = 1'b1;
                    memtoreg = 2'b11;
                    aluop = 3'b100;

                end

                // LUI -> U-Type
                7'b0110111: begin
                    regwrite = 1'b1;
                    instype  = 3'b100;
                    lui      = 1'b1;
                    memtoreg = 2'b11;
                    aluop = 3'b111;
                end

                // SYSTEM (ecall / ebreak)
                7'b1110011: begin
                    halt     = 1'b1;
                end

                default: begin

                end
            endcase
        end

endmodule
