module mem_decoder (
    input logic[1:0] lsb,
    input logic[2:0] funct3,
    input logic mem_write, mem_read,
    input logic[31:0] rs2,
    input logic[31:0] mem_rdata,
    input logic[31:0] alu_result,
    input logic mem_read_done,
    output logic[3:0] wstrb,
    output logic[31:0] mem_wdata,
    output logic[31:0] wb_data,
    output logic[31:0] mem_waddr, mem_raddr
);


    logic[7:0] sel_byte;
    logic[15:0] sel_hw;

     always_comb begin
        wstrb = '0;
        mem_wdata = rs2;
      
        mem_waddr = '0;

        if(mem_write) begin
            mem_waddr = alu_result;
            case(funct3)
              3'b000:begin
                case(lsb)
                   2'b00: begin
                    wstrb = 4'b0001;
                    mem_wdata = {24'b0 ,rs2[7:0]};
                   end
                   2'b01: begin
                    wstrb = 4'b0010;
                    mem_wdata = {16'b0 ,rs2[7:0], 8'b0};
                   end
                   2'b10: begin
                    wstrb = 4'b0100;
                    mem_wdata = {8'b0 ,rs2[7:0], 16'b0};
                   end
                   2'b11: begin
                    wstrb = 4'b1000;
                    mem_wdata = {rs2[7:0], 24'b0};
                   end
                endcase
              end
              3'b001: begin
                wstrb = lsb[1] ? 4'b1100 : 4'b0011;
                mem_wdata = lsb[1] ? {rs2[15:0], 16'b0} : {16'b0, rs2[15:0]};
              end
              3'b010: begin
                wstrb = 4'b1111;
                mem_wdata = rs2;
              end
              default: wstrb = 4'b0000;    
            endcase
        end
     end

     always_comb begin
          mem_raddr = '0;
          sel_byte = '0;
          sel_hw = '0;
          wb_data = '0;
        if(mem_read) begin
            mem_raddr = alu_result;
        if(mem_read_done) begin
        case(lsb)
            2'b00: sel_byte = mem_rdata[7:0];
            2'b01: sel_byte = mem_rdata[15:8];
            2'b10: sel_byte = mem_rdata[23:16];
            2'b11: sel_byte = mem_rdata[31:24];
        endcase

        sel_hw = lsb[1] ? mem_rdata[31:16] : mem_rdata[15:0];


        case(funct3)
            3'b000: begin
                wb_data = {{24{sel_byte[7]}}, sel_byte};
            end
            3'b001: begin
                wb_data = {{16{sel_hw[15]}}, sel_hw};
            end
            3'b010: begin
                wb_data = mem_rdata;
            end
            3'b100: begin
                wb_data = {24'b0, sel_byte};
            end
            3'b101: begin
                wb_data = {16'b0, sel_hw};
            end
            default: wb_data = mem_rdata;
        endcase
    end
     end
     else wb_data = alu_result;
    end

endmodule