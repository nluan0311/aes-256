/* ======================================
FILE     : baud_generator.v
AUTHOR   : UTE Chillicon
FUNCTION : UART 16X SAMPLE TICK GENERATOR
NOTE     : 115200 baud, oversample x16
====================================== */
`timescale 1ns / 1ps

module baud_generator #(
    parameter integer CLK_FREQ   = 50000000,
    parameter integer BAUD_RATE  = 115200,
    parameter integer OVERSAMPLE = 16
) (
    input  wire clk,
    input  wire rst,
    output wire baud_tick
);

    nco #(
        .CLK_FREQ   (CLK_FREQ),
        .BAUD_RATE  (BAUD_RATE),
        .OVERSAMPLE (OVERSAMPLE),
        .ACCUM_WIDTH(32)
    ) u_nco (
        .clk (clk),
        .rst (rst),
        .tick(baud_tick)
    );

endmodule
