########################################
# CLOCK
########################################
set_property PACKAGE_PIN Y9 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.0 [get_ports clk]

########################################
# RESET BUTTON (BTN0)
########################################
set_property PACKAGE_PIN T18 [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]
set_property PULLUP true [get_ports rst]

########################################
# STATUS LEDS
########################################
set_property PACKAGE_PIN T22 [get_ports alarm_led]
set_property PACKAGE_PIN T21 [get_ports warn_led]
set_property PACKAGE_PIN U22 [get_ports hb_led]

########################################
# RMS LED BAR (5 LEDs)
########################################
set_property PACKAGE_PIN U21 [get_ports {rms_led[0]}]
set_property PACKAGE_PIN V22 [get_ports {rms_led[1]}]
set_property PACKAGE_PIN W22 [get_ports {rms_led[2]}]
set_property PACKAGE_PIN U19 [get_ports {rms_led[3]}]
set_property PACKAGE_PIN U14 [get_ports {rms_led[4]}]

set_property IOSTANDARD LVCMOS33 [get_ports {alarm_led warn_led hb_led rms_led[*]}]