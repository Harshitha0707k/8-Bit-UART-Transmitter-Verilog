
`timescale 1ns/1ps

module tb_uart_transmitter;

reg clk = 0;
reg reset = 1;
reg start = 0;
reg [7:0] data_in = 0;

wire tx;
wire busy;
wire done;

uart_transmitter #(.CLKS_PER_BIT(4)) DUT (
    .clk(clk),
    .reset(reset),
    .start(start),
    .data_in(data_in),
    .tx(tx),
    .busy(busy),
    .done(done)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("uart.vcd");
    $dumpvars(0, tb_uart_transmitter);

    #20 reset = 0;

    // Test 1: ASCII A
    @(negedge clk);
    data_in = 8'b01000001;
    start = 1;

    @(negedge clk);
    start = 0;

    wait(done == 1);

    // Test 2: Second data pattern
    @(negedge clk);
    data_in = 8'b10100101;
    start = 1;

    @(negedge clk);
    start = 0;

    wait(done == 1);

    #20;
    $display("UART transmission completed successfully");

    $finish;
end

endmodule
