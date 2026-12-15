module forward_mux (
    input logic[1:0] sel,
    input logic[31:0] rs, aluresult_prev, resultw_prev2,
    output logic[31:0] out
);

always_comb begin
    
    case(sel)
        2'b00: out = rs;
        2'b01: out = aluresult_prev;
        2'b10: out = resultw_prev2;
        default: out = rs;
    endcase

end
endmodule