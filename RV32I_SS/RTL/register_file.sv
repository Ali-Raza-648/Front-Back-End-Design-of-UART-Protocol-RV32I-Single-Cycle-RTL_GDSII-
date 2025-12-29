module register_file #(
    parameter REGF_WIDTH  = 32
) (
    input logic RegWrite,clk,
    input logic [4:0] rs1_ad,rs2_ad,rd_ad,
    input logic [REGF_WIDTH-1:0] alu_result,
    output logic [REGF_WIDTH-1:0] rs1, rs2
);

logic [REGF_WIDTH-1:0] ram [0:31];

// initial begin
//     $readmemh("D:/RV32I_Micro/B_U_Type/reg.mem",ram);
// end

always_ff @(posedge clk) begin
    if (RegWrite == 1'b1 && rd_ad != 5'b00000) begin
         ram[rd_ad] = alu_result;
    end
end


assign rs1 = (rs1_ad == 5'b00000)? 0 : ram[rs1_ad];
assign rs2 = (rs1_ad == 5'b00000)? 0 : ram[rs2_ad];
    
endmodule