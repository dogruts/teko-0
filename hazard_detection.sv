module hazard_detection (
    input logic[4:0] rs1_id, rs2_id, rd_ex,
    input logic branch, jump,
    output logic stall_id, flush_ex, flush_id
);

    always_comb begin
        stall_id = 0;
        flush_ex = 0;
        flush_id = 0;
        if(branch || jump) begin
            flush_ex = 1;
            flush_id = 1;
        end
        else if(rs1_id == rd_ex || rs2_id == rd_ex) begin
            stall_id = 1;
            flush_ex = 1;
        end
    end
endmodule