module program_counter(
    input logic reset_n,clk,
    input logic [11:0] next_inst_adder,
    output logic [11:0] inst_addr
);
always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
        inst_addr = 0;
    end 
    else begin
            inst_addr = next_inst_adder;
        end
    end
endmodule