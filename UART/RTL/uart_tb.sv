module uart_tb;

    logic clk;
    logic reset_n;
    logic tx_start;
    logic [7:0] data_in;
    logic rx_data;
    logic tx_out;
    logic tx_status;
    logic rx_status;
    logic [7:0] data_out;
    logic SE;
    logic scan_in;
    logic scan_out;

    // Instantiate UART
    uart DUT (
        .clk(clk),
        .reset_n(reset_n),
        .tx_start(tx_start),
        .data_in(data_in),
        .rx_data(rx_data),
        .SE(SE),
        .scan_in(scan_in),
        .scan_out(scan_out),
        .tx_out(tx_out),
        .tx_status(tx_status),
        .rx_status(rx_status),
        .data_out(data_out)
    );
    
`ifdef SDF_TEST
initial
begin
$sdf_annotate("/home/cc/AliRaza_PD/Lab2/UART/uart_map.sdf", uart_tb.DUT, "sdf.log", "MAXIMUM");
end
`endif

    // Clock generation (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Simple loopback: connect TX output directly to RX input
    assign rx_data = tx_out;

    initial begin
        // Initialize signals
        reset_n = 0;
        tx_start = 0;
        data_in = 8'h00;
        SE=0;
        scan_in = 0;

        // Apply reset
        #104160;
        reset_n = 1;

        // Wait a little before sending
        #104160;

        // Send first byte
   
        data_in = 8'hA5; // 10100101
        tx_start = 1;
        SE=1;
        scan_in = 1;
        #1041600; // One clock
        tx_start = 0;
        SE=0;
        scan_in = 0;
        #104160
        //wait(rx_status == 0);
        // Send second byte
        data_in = 8'h3C; // 00111100
        tx_start = 1;
        #1041600;
        tx_start = 0;
        #104160;
        //wait(rx_status == 0);
        // End simulation
        $stop;
    end

    // Monitor output
    initial begin
        $monitor($time, " TX_OUT=%b RX_DATA=%b TX_STATUS=%b RX_STATUS=%b DATA_OUT=%h", 
                 tx_out, rx_data, tx_status, rx_status, data_out);
    end

endmodule
