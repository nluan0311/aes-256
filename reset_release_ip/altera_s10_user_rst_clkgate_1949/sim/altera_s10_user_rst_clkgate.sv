// (C) 2001-2025 Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License Subscription 
// Agreement, Altera IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


`timescale 1 ns / 1 ns
module altera_s10_user_rst_clkgate (
	output logic ninit_done
);

	localparam USER_RESET_DELAY = 0;
	
	initial begin
		#0 ninit_done = 1;
		#1 ninit_done = 0;
	end
					
	
endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "kD3RbAryVBJ0EflEyXb5aMAVbvYtl89xCYd2rFrsWUDMEEOMiI5TYFIf/3nk7EA7JbqFO1mtTnjcE/fhmIMz5k/qZLfOmRaDIcBSM2icwn7Nx88DSCXcux/25AteRN/NGQi3cyOg98B+yDnUrmkSfONWXus+FXQ1dk39UIvUnPpwXT37BbsHtCX7MEoVp86JoMQdMVdqPKjXNbmUhTewzAzQx1qzG92M4Y26/LHIZXJU8Qr2t0k9rXmSgOyhfWRUFhgiwAVjfQXtRBeq7WZaq2vrvwwcmqHvNmR3o5TPIzQ8trzSmUCSTPdpJfFB6plinNmmkgblb/CRP009DT8vyahsL4FERDU/Fuuebcds3UI6HPxwAA0TSMCWyi+0l2w8JM4IGFWNu3DwdbUHi68bRDhnw1/66h6ti/nOBTIi7McCB94Kl498kkDczVc9yNRha3jAYo0yXuwaq6c8O8Qw0V2BRtgobPnuLHW3lQR2EpsOgiXfJta7v0gPY7HXlXQ+4kgiqNvTJ774ppQpqt/ZndNLdGlJvFOgdjtgQzAppxVeT5Nd2COZZQBKanNw9iKGz2qpVPc2mZ4iR2eOpHnAH83DgvfYjMzTl4esyAm5LxMmEGNcKAUoDqbITW23KzJo9rOtfhEzFk6Cv4kJXty8Dwt3TEGR0WYnM3KyjAh3N2HrUhq0ME55Iw8ISJOl+ippyw+e+0SFqxr5noP4j1RvdwfCqGIw+kfLAZXAty1LBDytAqu/BsrNc7WZ4JsdDceOhnKJBoF5WGEvrtIbmzxmDJLvoyQGQ68ze2/olc1wQ3Tp3bpfrJD4onNj+giwqvv1elgGwZQULVrrCAbIgm3brlLj4kPA8+UR7sqsnj0lIi9kNKxlTOfGTPYmDaDPx9E50F2DVVOn04JFsyYm1LNys3HJS9S6A/KTNy0H/uRhW80fv4JzZMQdiUi0lC88hNOS0OTeXmPN6Ozvx7ai+BTOvr451Qf03KpdFiKGBSRHXrwubnj02DE746GWTzLa5JGR"
`endif