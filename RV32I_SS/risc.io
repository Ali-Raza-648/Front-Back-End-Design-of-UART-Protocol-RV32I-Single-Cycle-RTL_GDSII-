############################################################

IO Assignment File (Version 2)
For: datapath (3x32-bit Buses, 2 Control Pins)
- All 98 pins are assigned to the perimeter.
- Pins are distributed to balance routing complexity.
############################################################
version: 2

======================= North Edge (Clocks and Control) =======================
Pin Count: 2
offset: 2
Pin: clk               N 1      ;# Main System Clock
Pin: reset_n           N 1      ;# Asynchronous Reset

======================= East Edge (Instruction Bus Input) =======================
Pin Count: 32
offset: 2
Pin: instruction[0]    E 1
Pin: instruction[1]    E 1
Pin: instruction[2]    E 1
Pin: instruction[3]    E 1
Pin: instruction[4]    E 1
Pin: instruction[5]    E 1
Pin: instruction[6]    E 1
Pin: instruction[7]    E 1
Pin: instruction[8]    E 1
Pin: instruction[9]    E 1
Pin: instruction[10]   E 1
Pin: instruction[11]   E 1
Pin: instruction[12]   E 1
Pin: instruction[13]   E 1
Pin: instruction[14]   E 1
Pin: instruction[15]   E 1
Pin: instruction[16]   E 1
Pin: instruction[17]   E 1
Pin: instruction[18]   E 1
Pin: instruction[19]   E 1
Pin: instruction[20]   E 1
Pin: instruction[21]   E 1
Pin: instruction[22]   E 1
Pin: instruction[23]   E 1
Pin: instruction[24]   E 1
Pin: instruction[25]   E 1
Pin: instruction[26]   E 1
Pin: instruction[27]   E 1
Pin: instruction[28]   E 1
Pin: instruction[29]   E 1
Pin: instruction[30]   E 1
Pin: instruction[31]   E 1

======================= South Edge (Memory Read Bus Input) =======================
Pin Count: 32
offset: 2
Pin: mem_read[0]       S 1
Pin: mem_read[1]       S 1
Pin: mem_read[2]       S 1
Pin: mem_read[3]       S 1
Pin: mem_read[4]       S 1
Pin: mem_read[5]       S 1
Pin: mem_read[6]       S 1
Pin: mem_read[7]       S 1
Pin: mem_read[8]       S 1
Pin: mem_read[9]       S 1
Pin: mem_read[10]      S 1
Pin: mem_read[11]      S 1
Pin: mem_read[12]      S 1
Pin: mem_read[13]      S 1
Pin: mem_read[14]      S 1
Pin: mem_read[15]      S 1
Pin: mem_read[16]      S 1
Pin: mem_read[17]      S 1
Pin: mem_read[18]      S 1
Pin: mem_read[19]      S 1
Pin: mem_read[20]      S 1
Pin: mem_read[21]      S 1
Pin: mem_read[22]      S 1
Pin: mem_read[23]      S 1
Pin: mem_read[24]      S 1
Pin: mem_read[25]      S 1
Pin: mem_read[26]      S 1
Pin: mem_read[27]      S 1
Pin: mem_read[28]      S 1
Pin: mem_read[29]      S 1
Pin: mem_read[30]      S 1
Pin: mem_read[31]      S 1

======================= West Edge (Final Output Bus) =======================
Pin Count: 32
offset: 2
Pin: final_out[0]      W 1
Pin: final_out[1]      W 1
Pin: final_out[2]      W 1
Pin: final_out[3]      W 1
Pin: final_out[4]      W 1
Pin: final_out[5]      W 1
Pin: final_out[6]      W 1
Pin: final_out[7]      W 1
Pin: final_out[8]      W 1
Pin: final_out[9]      W 1
Pin: final_out[10]     W 1
Pin: final_out[11]     W 1
Pin: final_out[12]     W 1
Pin: final_out[13]     W 1
Pin: final_out[14]     W 1
Pin: final_out[15]     W 1
Pin: final_out[16]     W 1
Pin: final_out[17]     W 1
Pin: final_out[18]     W 1
Pin: final_out[19]     W 1
Pin: final_out[20]     W 1
Pin: final_out[21]     W 1
Pin: final_out[22]     W 1
Pin: final_out[23]     W 1
Pin: final_out[24]     W 1
Pin: final_out[25]     W 1
Pin: final_out[26]     W 1
Pin: final_out[27]     W 1
Pin: final_out[28]     W 1
Pin: final_out[29]     W 1
Pin: final_out[30]     W 1
Pin: final_out[31]     W 1