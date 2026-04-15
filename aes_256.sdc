#**************************************************************
# 1. Khai báo Clock cơ bản
#**************************************************************
create_clock -name clk -period "50.000000 MHz" [get_ports clk]

# Tự động suy luận clock từ PLL (nếu có dùng)
#derive_pll_clocks

# Tự động tính toán Clock Jitter/Uncertainty (Bắt buộc)
derive_clock_uncertainty

#**************************************************************
# 2. Xử lý DRC: TMC-20011 và TMC-20012 (Missing Delays)
#**************************************************************
# Gán Dummy Delay (0ns) cho tất cả I/O để thỏa mãn công cụ phân tích tĩnh (Signoff DRC)
set_input_delay -clock clk 0.0 [get_ports {rst_n uart_rx_pin}]
set_output_delay -clock clk 0.0 [get_ports {uart_tx_pin led_uart led_ready}]

#**************************************************************
# 3. Loại bỏ I/O Asynchronous ra khỏi việc ép Timing (False Path)
#**************************************************************
# Mặc dù đã gán Dummy Delay ở trên, ta vẫn thiết lập False Path để 
# báo cho Fitter biết đây là các chân giao tiếp người dùng/ngoại vi bất đồng bộ,
# không cần tối ưu độ trễ định tuyến (routing delay).
set_false_path -from [get_ports {rst_n uart_rx_pin}]
set_false_path -to [get_ports {uart_tx_pin led_uart led_ready}]
