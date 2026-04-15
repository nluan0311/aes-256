/* ======================================
FILE     : nco.v
AUTHOR   : UTE Chillicon
FUNCTION : NCO TICK GENERATOR
NOTE     : DEFAULT FOR DE25 50 MHz CLOCK
====================================== */
`timescale 1ns / 1ps

module nco #(
    parameter integer CLK_FREQ    = 50000000,
    parameter integer BAUD_RATE   = 115200,
    parameter integer OVERSAMPLE  = 16,
    parameter integer ACCUM_WIDTH = 32
) (
    input  wire clk,
    input  wire rst,
    output wire tick
);

    localparam [ACCUM_WIDTH-1:0] INCREMENT =
        ((64'd1 * BAUD_RATE * OVERSAMPLE) << ACCUM_WIDTH) / CLK_FREQ;

    reg  [ACCUM_WIDTH-1:0] accum_reg;
    wire [ACCUM_WIDTH-1:0] accum_next;
    wire carry_out;

    assign {carry_out, accum_next} = accum_reg + INCREMENT;

    always @(posedge clk or posedge rst) begin
        if (rst)
            accum_reg <= {ACCUM_WIDTH{1'b0}};
        else
            accum_reg <= accum_next;
    end

    assign tick = carry_out;

endmodule
