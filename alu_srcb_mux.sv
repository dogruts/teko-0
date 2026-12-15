module alu_srcb_mux (
    input logic alusrcb,
    input logic[31:0] rs2, imm_ext,
    output logic[31:0] out
);

    always_comb begin
        out = alusrcb ? rs2 : imm_ext;
    end


endmodule