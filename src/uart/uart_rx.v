/* ======================================
FILE     : uart_rx.v
AUTHOR   : UTE Chillicon
FUNCTION : UART RECEIVER (8N1, 16X)
====================================== */
`timescale 1ns / 1ps

module uart_rx (
    input  wire       clk,
    input  wire       rst,
    input  wire       rx_pin,
    input  wire       baud_tick,
    output reg        rx_done,
    output reg [7:0]  rx_data
);

    localparam [1:0] S_IDLE  = 2'd0,
                     S_START = 2'd1,
                     S_DATA  = 2'd2,
                     S_STOP  = 2'd3;

    localparam [3:0] MID_TICK = 4'd7;
    localparam [3:0] END_TICK = 4'd15;

    reg [1:0] state;
    reg [3:0] sample_count;
    reg [2:0] bit_count;
    reg [7:0] data_buf;

    reg rx_sync0, rx_sync1;
    wire rx_s;

    assign rx_s = rx_sync1;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            rx_sync0 <= 1'b1;
            rx_sync1 <= 1'b1;
        end
        else begin
            rx_sync0 <= rx_pin;
            rx_sync1 <= rx_sync0;
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state        <= S_IDLE;
            sample_count <= 4'd0;
            bit_count    <= 3'd0;
            data_buf     <= 8'd0;
            rx_data      <= 8'd0;
            rx_done      <= 1'b0;
        end
        else begin
            rx_done <= 1'b0;

            if (baud_tick) begin
                case (state)
                    S_IDLE: begin
                        sample_count <= 4'd0;
                        bit_count    <= 3'd0;
                        if (rx_s == 1'b0)
                            state <= S_START;
                    end

                    S_START: begin
                        if (sample_count == MID_TICK) begin
                            if (rx_s == 1'b0) begin
                                sample_count <= 4'd0;
                                bit_count    <= 3'd0;
                                state        <= S_DATA;
                            end
                            else begin
                                state <= S_IDLE;
                            end
                        end
                        else begin
                            sample_count <= sample_count + 1'b1;
                        end
                    end

                    S_DATA: begin
                        if (sample_count == END_TICK) begin
                            sample_count <= 4'd0;
                            data_buf <= {rx_s, data_buf[7:1]};
                            if (bit_count == 3'd7)
                                state <= S_STOP;
                            else
                                bit_count <= bit_count + 1'b1;
                        end
                        else begin
                            sample_count <= sample_count + 1'b1;
                        end
                    end

                    S_STOP: begin
                        if (sample_count == END_TICK) begin
                            sample_count <= 4'd0;
                            state        <= S_IDLE;
                            if (rx_s == 1'b1) begin
                                rx_data <= data_buf;
                                rx_done <= 1'b1;
                            end
                        end
                        else begin
                            sample_count <= sample_count + 1'b1;
                        end
                    end

                    default: begin
                        state <= S_IDLE;
                    end
                endcase
            end
        end
    end

endmodule
