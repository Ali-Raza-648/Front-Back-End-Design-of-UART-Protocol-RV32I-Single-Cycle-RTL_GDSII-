module uart(
    input  logic clk, reset_n, tx_start,
    input  logic [7:0] data_in,
    input  logic rx_data,
    output logic tx_out,
    output logic tx_status,
    output logic rx_status,
    output logic [7:0] data_out
);

    transmitter TX (
        .clk(clk), .reset_n(reset_n), .tx_start(tx_start), .data_in(data_in),
        .tx_out(tx_out), .busy(tx_status)
    );

    receiver RX (
        .clk(clk), .reset_n(reset_n), .data_in(rx_data),
        .data_out(data_out), .busy(rx_status)
    );

endmodule

module transmitter(
    input  logic clk, reset_n, tx_start,
    input  logic [7:0] data_in,
    output logic tx_out, busy
);

    logic bb_clk1,bb_clk;
    logic rs_counter, c_reach, c_start;
    logic p_load, p_shift, p_d;
    logic [1:0] mux_sel;
    logic [2:0] count;

    baud_clk BAUD_TX(.clk(clk), .reset_n(reset_n), .b_clk(bb_clk1));

    always_ff @(posedge bb_clk1 or negedge reset_n) begin
    if (!reset_n) begin
        count <= 0;
        bb_clk <= 0;
    end else if (count == 3) begin
        bb_clk <= ~bb_clk;
        count <= 0;
    end else begin
        count <= count + 1;
    end
    end

    main_fsm FSM(
        .clk(bb_clk), .reset_n(reset_n), .countereached(c_reach), .tx_start(tx_start),
        .start(c_start), .load(p_load), .shift(p_shift), .reset_counter(rs_counter),
        .busy(busy), .mux_sel(mux_sel)
    );

    counter CNT(
        .reset_n(reset_n), .b_clk(bb_clk), .start(c_start), .reset_counter(rs_counter),
        .counter_reach(c_reach)
    );

    piso SHIFT(
        .data_in(data_in), .b_clk(bb_clk), .shift(p_shift), .load(p_load), .s_out(p_d)
    );

    mux_4x1 MUX(
        .i0(1'b0), .i1(p_d), .i2(1'b1), .i3(1'b1), .sel(mux_sel), .out(tx_out)
    );

endmodule

module baud_clk(
    input logic clk, reset_n,
    output logic b_clk
);
    parameter integer COUNT = 651; // 100 MHz / (9600 * 8)
    logic [10:0] count;
    logic clk_en = 0;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            count <= 0;
            clk_en <= 0;
        end else if (count == COUNT - 1) begin
            clk_en <= ~clk_en;
            count <= 0;
        end else begin
            count <= count + 1;
        end
    end

    assign b_clk = clk_en;

endmodule

module main_fsm(
    input  logic clk, reset_n, countereached, tx_start,
    output logic start, load, shift, reset_counter, busy,
    output logic [1:0] mux_sel
);
    typedef enum logic [1:0] {
        IDLE, START, DATA, STOP
    } state_t;

    state_t S, NS;
    
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            S <= IDLE;
        else
            S <= NS;
    end

    always_comb begin
        NS = S;
        case (S)
            IDLE:  NS = tx_start ? START : IDLE;
            START: NS = DATA;
            DATA:  NS = countereached ? STOP : DATA;
            STOP:  NS = IDLE;
        endcase
    end

    always_comb begin
        start = 0; load = 0; shift = 0; reset_counter = 1; busy = 0;
        mux_sel = 2'b11;
        case (S)
            IDLE: begin
                reset_counter = 0;
                busy = 0;
            end
            START: begin
                start = 1; load = 1; mux_sel = 2'b00;
                reset_counter = 1; busy = 1;
            end
            DATA: begin
                start = 1; shift = 1; mux_sel = 2'b01;
                busy = 1;
            end
            STOP: begin
                mux_sel = 2'b10;
                busy = 1;
            end
        endcase
    end
endmodule

module counter(
    input  logic reset_n, b_clk, start, reset_counter,
    output logic counter_reach
);
    logic [3:0] count;

    always_ff @(posedge b_clk or negedge reset_n) begin
        if (!reset_n)
            count <= 0;
        else if (!reset_counter)
            count <= 0;
        else if (start)
            count <= count + 1;
    end

    assign counter_reach = (count == 8);
endmodule

module piso(
    input  logic [7:0] data_in,
    input  logic b_clk, load, shift,
    output logic s_out
);
    logic [7:0] temp;

    always_ff @(posedge b_clk) begin
        if (load)
            temp <= data_in;
        else if (shift)
            temp <= temp >> 1;
    end

    assign s_out = temp[0];
endmodule

module mux_4x1(
    input  logic i0, i1, i2, i3,
    input  logic [1:0] sel,
    output logic out
);
    always_comb begin
        case (sel)
            2'b00: out = i0;
            2'b01: out = i1;
            2'b10: out = i2;
            default: out = i3;
        endcase
    end
endmodule

module receiver(
    input  logic clk, reset_n, data_in,
    output logic [7:0] data_out,
    output logic busy
);
    logic bclk8;
    baud_clk BAUD_RX(.clk(clk), .reset_n(reset_n), .b_clk(bclk8)); // 100 MHz / (9600*8)

    logic [3:0] sample_count;  // counts 0..7 within each bit
    logic [3:0] bit_index;     // counts bit positions (0=start, 1-8=data, 9=stop)
    logic [7:0] rx_shift;      // stores received data
    logic receiving;

    always_ff @(posedge bclk8 or negedge reset_n) begin
        if (!reset_n) begin
            sample_count <= 0;
            bit_index <= 0;
            rx_shift <= 0;
            receiving <= 0;
        end 
        else if (!receiving) begin
            if (data_in == 1'b0) begin
                // Detected start bit, begin receiving
                receiving <= 1;
                sample_count <= 0;
                bit_index <= 0;
            end
        end 
        else begin
            sample_count <= sample_count + 1;

            if (sample_count == 4) begin
                // Mid-bit sample point
                if (bit_index == 0) begin
                    // still in start bit, do nothing
                end 
                else if (bit_index >= 1 && bit_index <= 8) begin
                    rx_shift <= {data_in, rx_shift[7:1]}; // LSB first
                end
            end

            if (sample_count == 7) begin
                // End of this bit, move to next bit
                sample_count <= 0;
                bit_index <= bit_index + 1;

                if (bit_index == 9) begin
                    // Finished stop bit
                    receiving <= 0;
                end
            end
        end
    end

    assign data_out = (!receiving && bit_index == 10) ? rx_shift : 8'b0;
    assign busy = receiving;
endmodule
