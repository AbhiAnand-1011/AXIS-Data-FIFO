`timescale 1ns / 1ps

module sync_fifo_tb();

    localparam data_width = 32;
    localparam fifo_depth = 16;

    reg clk;
    reg rst_n;
    reg wr_en;
    reg [data_width-1:0] data_in;
    reg rd_en;

    wire [data_width-1:0] data_out;
    wire full;
    wire empty;

    sync_fifo #(
        .data_width(data_width),
        .fifo_depth(fifo_depth)
    ) uut (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .data_in(data_in),
        .rd_en(rd_en),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;
        
        #20;
        rst_n = 1;
        
        #10;
        wr_en = 1;
        data_in = 32'h1111; #10;
        data_in = 32'h2222; #10;
        data_in = 32'h3333; #10;
        data_in = 32'h4444; #10;
        
        wr_en = 0;
        data_in = 32'h0000;
        
        #30;
        rd_en = 1;
        #40;
        rd_en = 0;
        
        #20;
        $finish;
    end

endmodule