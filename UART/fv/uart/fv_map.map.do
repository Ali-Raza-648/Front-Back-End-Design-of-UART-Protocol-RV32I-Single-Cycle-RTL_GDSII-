
//input ports
add mapped point clk clk -type PI PI
add mapped point reset_n reset_n -type PI PI
add mapped point tx_start tx_start -type PI PI
add mapped point data_in[7] data_in[7] -type PI PI
add mapped point data_in[6] data_in[6] -type PI PI
add mapped point data_in[5] data_in[5] -type PI PI
add mapped point data_in[4] data_in[4] -type PI PI
add mapped point data_in[3] data_in[3] -type PI PI
add mapped point data_in[2] data_in[2] -type PI PI
add mapped point data_in[1] data_in[1] -type PI PI
add mapped point data_in[0] data_in[0] -type PI PI
add mapped point rx_data rx_data -type PI PI

//output ports
add mapped point tx_out tx_out -type PO PO
add mapped point tx_status tx_status -type PO PO
add mapped point rx_status rx_status -type PO PO
add mapped point data_out[7] data_out[7] -type PO PO
add mapped point data_out[6] data_out[6] -type PO PO
add mapped point data_out[5] data_out[5] -type PO PO
add mapped point data_out[4] data_out[4] -type PO PO
add mapped point data_out[3] data_out[3] -type PO PO
add mapped point data_out[2] data_out[2] -type PO PO
add mapped point data_out[1] data_out[1] -type PO PO
add mapped point data_out[0] data_out[0] -type PO PO

//inout ports




//Sequential Pins
add mapped point RX/BAUD_RX/count[7]/q RX_BAUD_RX_count_reg[7]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[10]/q RX_BAUD_RX_count_reg[10]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[9]/q RX_BAUD_RX_count_reg[9]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[6]/q RX_BAUD_RX_count_reg[6]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[8]/q RX_BAUD_RX_count_reg[8]/Q -type DFF DFF
add mapped point RX/bit_index[3]/q RX_bit_index_reg[3]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[3]/q RX_BAUD_RX_count_reg[3]/Q -type DFF DFF
add mapped point RX/bit_index[2]/q RX_bit_index_reg[2]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[5]/q RX_BAUD_RX_count_reg[5]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[1]/q RX_BAUD_RX_count_reg[1]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[0]/q RX_BAUD_RX_count_reg[0]/Q -type DFF DFF
add mapped point RX/BAUD_RX/clk_en/q RX_BAUD_RX_clk_en_reg/Q -type DFF DFF
add mapped point RX/bit_index[1]/q RX_bit_index_reg[1]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[4]/q RX_BAUD_RX_count_reg[4]/Q -type DFF DFF
add mapped point TX/CNT/count[3]/q TX_CNT_count_reg[3]/Q -type DFF DFF
add mapped point RX/rx_shift[0]/q RX_rx_shift_reg[0]/Q -type DFF DFF
add mapped point RX/rx_shift[1]/q RX_rx_shift_reg[1]/Q -type DFF DFF
add mapped point RX/rx_shift[3]/q RX_rx_shift_reg[3]/Q -type DFF DFF
add mapped point RX/rx_shift[2]/q RX_rx_shift_reg[2]/Q -type DFF DFF
add mapped point RX/rx_shift[6]/q RX_rx_shift_reg[6]/Q -type DFF DFF
add mapped point RX/rx_shift[5]/q RX_rx_shift_reg[5]/Q -type DFF DFF
add mapped point RX/rx_shift[4]/q RX_rx_shift_reg[4]/Q -type DFF DFF
add mapped point RX/rx_shift[7]/q RX_rx_shift_reg[7]/Q -type DFF DFF
add mapped point RX/receiving/q RX_receiving_reg/Q -type DFF DFF
add mapped point TX/CNT/count[1]/q TX_CNT_count_reg[1]/Q -type DFF DFF
add mapped point TX/CNT/count[0]/q TX_CNT_count_reg[0]/Q -type DFF DFF
add mapped point TX/CNT/count[2]/q TX_CNT_count_reg[2]/Q -type DFF DFF
add mapped point RX/bit_index[0]/q RX_bit_index_reg[0]/Q -type DFF DFF
add mapped point RX/sample_count[2]/q RX_sample_count_reg[2]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[0]/q TX_SHIFT_temp_reg[0]/Q -type DFF DFF
add mapped point RX/BAUD_RX/count[2]/q RX_BAUD_RX_count_reg[2]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[2]/q TX_SHIFT_temp_reg[2]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[1]/q TX_SHIFT_temp_reg[1]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[4]/q TX_SHIFT_temp_reg[4]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[5]/q TX_SHIFT_temp_reg[5]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[3]/q TX_SHIFT_temp_reg[3]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[6]/q TX_SHIFT_temp_reg[6]/Q -type DFF DFF
add mapped point RX/sample_count[1]/q RX_sample_count_reg[1]/Q -type DFF DFF
add mapped point TX/SHIFT/temp[7]/q TX_SHIFT_temp_reg[7]/Q -type DFF DFF
add mapped point TX/FSM/S[0]/q TX_FSM_S_reg[0]/Q -type DFF DFF
add mapped point RX/sample_count[0]/q RX_sample_count_reg[0]/Q -type DFF DFF
add mapped point TX/FSM/S[1]/q TX_FSM_S_reg[1]/Q -type DFF DFF
add mapped point TX/count[1]/q TX_count_reg[1]/Q -type DFF DFF
add mapped point TX/bb_clk/q TX_bb_clk_reg/Q -type DFF DFF
add mapped point TX/count[0]/q TX_count_reg[0]/Q -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
