####################################################################################################
## Clock Definition
####################################################################################################
# Replace your create_clock line with:
# clock_period = output_delay + uncertainty + input_delay + data_path
# = 1000 ps + 2000 ps + 1000 ps + 170 ps = 4170 ps = 4.170 ns
create_clock -name clk -period 8 -waveform {0 4} [get_ports "clk"]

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
set_input_delay -max 1.0 [get_ports "instruction"] -clock [get_clocks "clk"]
set_input_delay -max 1.0 [get_ports "mem_read"] -clock [get_clocks "clk"]



####################################################################################################
## Output Constraints
####################################################################################################

# Output delay constraint on "count" relative to clk
# - Maximum delay: 1 ns
set_output_delay -max 1.0 [get_ports "final_out"] -clock [get_clocks "clk"]
