module last_mux(
    input logic [31:0] mem_read, alu_result,
    input logic MemToReg,
    output logic [31:0] final_out 
);

always_comb begin
    case (MemToReg)
        1'b0: final_out = alu_result;
        1'b1: final_out = mem_read;
    endcase
end
    
endmodule 