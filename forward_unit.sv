module forward_unit (
    input logic[4:0] rs1_ex,rs2_ex, rd_mem, rd_wb,
    input logic regwrite_ex,  
    output logic[1:0] sel_a, sel_b
);

    always_comb begin
        if(regwrite_ex) begin
        if(rs1_ex == rd_mem) begin
            sel_a = 2'b01;
        end
        else if(rs1_ex == rd_wb) begin
            sel_a = 2'b10;
        end
        else sel_a = 2'b00;
        if(rs2_ex == rd_mem) begin
            sel_b = 2'b01;
        end
        else if(rs2_ex == rd_wb) begin
            sel_b = 2'b10;
        end
        else sel_b = 2'b00;
        end
        else begin
            sel_a = '0;
            sel_b = '0;
        end
    end
    


endmodule