####################################################################################################
## Clock Definition
####################################################################################################

####################################################################################################
## Clock Definition
####################################################################################################

# Primary clock on input port "clk"
# To target slack ≈ 0:
#   data_path ~ 681 ps, uncertainty ~ 10 ps
#   clock period = 0.691 ns (~1.45 GHz)
create_clock -name clk -period 0.633 -waveform {0 0.3165} [get_ports "clk"]



####################################################################################################
## Clock Uncertainty (Jitter/Skew)
####################################################################################################

# Setup uncertainty (added during setup analysis for safety margin)
set_clock_uncertainty -setup 2 [get_clocks "clk"]

# Hold uncertainty (added during hold analysis for safety margin)
set_clock_uncertainty -hold 1 [get_clocks "clk"]

# Override with very small uncertainty for clk port (fine-tuned)
set_clock_uncertainty 0.01 [get_ports "clk"]


####################################################################################################
## Clock Transition (Slew)
####################################################################################################

# Specify input transition times for the clock signal
set_clock_transition -rise 0.1 [get_clocks "clk"]   ;# Rise time = 0.1 ns
set_clock_transition -fall 0.1 [get_clocks "clk"]   ;# Fall time = 0.1 ns


####################################################################################################
## Input Constraints
####################################################################################################

# Input delay constraint on "reset" relative to clk
# - Maximum delay: 1 ns
set_input_delay -max 1.0 [get_ports "reset_n"] -clock [get_clocks "clk"]
set_input_delay -max 1.0 [get_ports "tx_start"] -clock [get_clocks "clk"]
set_input_delay -max 1.0 [get_ports "data_in"] -clock [get_clocks "clk"]
set_input_delay -max 1.0 [get_ports "rx_data"] -clock [get_clocks "clk"]


####################################################################################################
## Output Constraints
####################################################################################################

# Output delay constraint on "count" relative to clk
# - Maximum delay: 1 ns
set_output_delay -max 1.0 [get_ports "tx_out"] -clock [get_clocks "clk"]
set_output_delay -max 1.0 [get_ports "tx_status"] -clock [get_clocks "clk"]
set_output_delay -max 1.0 [get_ports "rx_status"] -clock [get_clocks "clk"]
set_output_delay -max 1.0 [get_ports "data_out"] -clock [get_clocks "clk"]

