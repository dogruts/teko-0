module alu #(
    parameter int DATA_WIDTH = 32
)(
    input logic[2:0] aluop,
    input logic[2:0] funct3,
    input logic[6:0] funct7,
    input logic branch, jump,
    input logic[DATA_WIDTH-1:0] srca, srcb,
    input logic auipc, lui,
    output logic[DATA_WIDTH-1:0] result,
    output logic pc
);

    

    logic br;

    assign pc = ~br;

    always_comb begin
        br = 0;
        result = '0;
        case(aluop)
            3'b001: begin
                result = srca + srcb;
            end
            3'b010: begin
                case(funct3)
                    3'b000: begin
                        if(!funct7[5]) result = srca+srcb;
                        else result = srca-srcb;
                    end
                    3'b001: begin
                        result = srca << srcb;
                    end
                    3'b010: begin
                        result = $signed(srca) < $signed(srcb);
                    end
                    3'b011: begin
                        result = srca < srcb;
                    end
                    3'b100: begin
                        result = srca ^ srcb;
                    end
                    3'b101: begin
                        if(!funct7[5]) result = srca >> srcb;
                        else result = $signed(srca) >>> srcb;
                    end
                    3'b110: begin
                        result = srca | srcb;
                    end
                    3'b111: begin
                        result = srca & srcb;
                    end
                    default: result = '0;
                endcase
            end
            3'b011: begin
                if(branch) begin
                case(funct3)
                    3'b000: begin
                        br = srca == srcb;
                    end
                    3'b001: begin
                        br = (srca != srcb);
                    end
                    3'b100: begin
                        br = $signed(srca) < $signed(srcb);
                    end
                    3'b101: begin
                        br = $signed(srca) >= $signed(srcb);
                    end
                    3'b110: begin
                        br = srca < srcb;
                    end
                    3'b111: begin
                        br = srca >= srcb;
                    end
                    default: br = 0;
                endcase
            end
            end
            3'b100: begin
                if(auipc) begin
                    result = srca + srcb;
                end
            end
            3'b101: begin
                if(jump) begin
                    
                end
            end
            3'b111: begin
                if(lui) result = srcb;
            end
            default: begin
                
            end
        endcase
    end


endmodule