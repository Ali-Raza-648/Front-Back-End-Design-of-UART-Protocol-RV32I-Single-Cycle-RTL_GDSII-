module top_tb();

logic reset_n, clk;
logic [31:0] final_out;
logic [31:0] instruction;
logic [31:0] mem_read;
logic SE;
logic scan_in;
logic scan_out;
  

datapath DUT(.reset_n(reset_n),.clk(clk),.instruction(instruction),.mem_read(mem_read),
                      .SE(SE),.scan_in(scan_in),.scan_out(scan_out),.final_out(final_out));

`ifdef SDF_TEST
initial
begin
$sdf_annotate("/home/cc/AliRaza_PD/Lab2/RV32I_SS/datapath_map.sdf", top_tb.DUT, "sdf.log", "MAXIMUM");
end
`endif

initial begin 
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin 
    reset_n = 0;
    instruction= 0;
    mem_read = 0;
    SE = 0;
    scan_in = 0;
    #10;
    reset_n = 1;
    #10;
    instruction=32'h00500293;
    #10;
    SE = 1;
    scan_in = 1;
    instruction=32'h00200313;
    #10;
    SE = 0;
    scan_in = 0;
    instruction=32'h406283B3;

    #20;
    $stop;
end
    
endmodule
