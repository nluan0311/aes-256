/* ======================================
FILE     : uart_tx.v
AUTHOR   : UTE Chillicon
FUNCTION : UART TRANSMITTER (8N1, 16X)
====================================== */
`timescale 1ns / 1ps

module uart_tx (
    input  wire       clk,
    input  wire       rst,
    input  wire       tx_start,
    input  wire       baud_tick,
    input  wire [7:0] tx_data,
    output reg        tx_pin,
    output wire       tx_busy
);

    localparam [1:0] S_IDLE  = 2'd0,
                     S_START = 2'd1,
                     S_DATA  = 2'd2,
                     S_STOP  = 2'd3;

	localparam integer OVERSAMPLE_COUNT = 16; 

    reg [1:0] state;
    reg [3:0] tick_count;
    reg [2:0] bit_count;
    reg [9:0] tx_shift;

    assign tx_busy = (state != S_IDLE);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state      <= S_IDLE;
            tick_count <= 4'd0;
            bit_count  <= 3'd0;
            tx_shift   <= 10'h3FF;
            tx_pin     <= 1'b1;
        end
        else begin
            case (state)
                S_IDLE: begin
                    tx_pin <= 1'b1;
                    tick_count <= 4'd0;
                    bit_count  <= 3'd0;
                    if (tx_start) begin
                        tx_shift <= {1'b1, tx_data, 1'b0};
                        state    <= S_START;
                    end
                end

                S_START: begin
                    tx_pin <= 1'b0;
                    if (baud_tick) begin
                        if (tick_count == OVERSAMPLE_COUNT - 1'b1) begin
                            tick_count <= 4'd0;
                            state      <= S_DATA;
                        end
                        else begin
                            tick_count <= tick_count + 1'b1;
                        end
                    end
                end

                S_DATA: begin
                    tx_pin <= tx_shift[bit_count + 1'b1];
                    if (baud_tick) begin
                        if (tick_count == OVERSAMPLE_COUNT - 1'b1) begin
                            tick_count <= 4'd0;
                            if (bit_count == 3'd7) begin
                                bit_count <= 3'd0;
                                state     <= S_STOP;
                            end
                            else begin
                                bit_count <= bit_count + 1'b1;
                            end
                        end
                        else begin
                            tick_count <= tick_count + 1'b1;
                        end
                    end
                end

                S_STOP: begin
                    tx_pin <= 1'b1;
                    if (baud_tick) begin
                        if (tick_count == OVERSAMPLE_COUNT - 1'b1) begin
                            tick_count <= 4'd0;
                            state      <= S_IDLE;
                        end
                        else begin
                            tick_count <= tick_count + 1'b1;
                        end
                    end
                end

                default: begin
                    state <= S_IDLE;
                end
            endcase
        end
    end
				
endmodule
