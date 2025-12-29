module pc_mux(
    input logic [11:0] addr,alu_offset,
    input logic jump,br_taken,
    output logic [11:0] pc_address
);

always_comb begin
    if (jump) begin
        pc_address = alu_offset;
    end 
    else if (br_taken) begin
        pc_address = alu_offset;
    end
    else begin
        pc_address = addr;
    end
end
    
endmodule