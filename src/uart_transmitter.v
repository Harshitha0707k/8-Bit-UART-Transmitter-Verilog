
`timescale 1ns/1ps

module uart_transmitter #(parameter CLKS_PER_BIT = 4)(
    input clk,
    input reset,
    input start,
    input [7:0] data_in,
    output reg tx,
    output busy,
    output reg done
);

localparam IDLE      = 2'b00,
           START_BIT = 2'b01,
           DATA_BITS = 2'b10,
           STOP_BIT  = 2'b11;

reg [1:0] state;
reg [7:0] shift_reg;
integer bit_index;
integer count;

assign busy = (state != IDLE);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        shift_reg <= 8'b0;
        bit_index <= 0;
        count <= 0;
        done <= 0;
    end else begin
        done <= 0;

        case (state)
            IDLE: begin
                count <= 0;
                if (start) begin
                    shift_reg <= data_in;
                    bit_index <= 0;
                    state <= START_BIT;
                end
            end

            START_BIT: begin
                if (count == CLKS_PER_BIT-1) begin
                    count <= 0;
                    state <= DATA_BITS;
                end else count <= count + 1;
            end

            DATA_BITS: begin
                if (count == CLKS_PER_BIT-1) begin
                    count <= 0;
                    shift_reg <= {1'b0, shift_reg[7:1]};
                    if (bit_index == 7)
                        state <= STOP_BIT;
                    else bit_index <= bit_index + 1;
                end else count <= count + 1;
            end

            STOP_BIT: begin
                if (count == CLKS_PER_BIT-1) begin
                    count <= 0;
                    state <= IDLE;
                    done <= 1;
                end else count <= count + 1;
            end

            default: state <= IDLE;
        endcase
    end
end

always @(*) begin
    case (state)
        IDLE:      tx = 1'b1;
        START_BIT: tx = 1'b0;
        DATA_BITS: tx = shift_reg[0];
        STOP_BIT:  tx = 1'b1;
        default:   tx = 1'b1;
    endcase
end

endmodule
