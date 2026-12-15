module register_file #(
    parameter int REGISTER_COUNT = 32,
    parameter int DATA_WIDTH = 32
)(
    input logic clk, rst_n,
    input logic[4:0] rs1, rs2, rd,
    input logic wren,
    input logic[DATA_WIDTH-1:0] wrdata,
    output logic[DATA_WIDTH-1:0] data1, data2
);

    logic[DATA_WIDTH-1:0] regs[1:31];

    assign data1 = (rs1 == 5'd0) ? '0 : regs[rs1];
    assign data2 = (rs2 == 5'd0) ? '0 : regs[rs2];



    always_ff @(negedge clk or negedge rst_n) begin
        if(!rst_n) begin
            for(int i = 1; i<32; i++) begin
                regs[i] <= '0;
            end
        end
        else begin
           
            if(wren) begin
                regs[rd] <= wrdata;
            end
        end

    end


endmodule