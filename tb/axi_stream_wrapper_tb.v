`timescale 1ns / 1ps

module axi_stream_wrapper_tb();

    localparam data_width = 32;
    localparam fifo_depth = 16;

    reg                   clk;
    reg                   rst_n;

    reg                   s_axis_tvalid;
    wire                  s_axis_tready;
    reg  [data_width-1:0] s_axis_tdata;

    wire                  m_axis_tvalid;
    reg                   m_axis_tready;
    wire [data_width-1:0] m_axis_tdata;

    wire [4:0]            data_count;
    wire                  transfer_complete;

    axi_stream_wrapper #(
        .data_width(data_width),
        .fifo_depth(fifo_depth)
    ) uut (
        .clk(clk),
        .rst_n(rst_n),
        .s_axis_tvalid(s_axis_tvalid),
        .s_axis_tready(s_axis_tready),
        .s_axis_tdata(s_axis_tdata),
        .m_axis_tvalid(m_axis_tvalid),
        .m_axis_tready(m_axis_tready),
        .m_axis_tdata(m_axis_tdata),
        .data_count(data_count),
        .transfer_complete(transfer_complete)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst_n = 0;
        s_axis_tvalid = 0;
        s_axis_tdata = 0;
        m_axis_tready = 0;
        
        #20;
        rst_n = 1;
        
        #10;
        s_axis_tvalid = 1;
        s_axis_tdata = 32'h1111; #10;
        s_axis_tdata = 32'h2222; #10;
        s_axis_tdata = 32'h3333; #10;
        s_axis_tdata = 32'h4444; #10;
        
        s_axis_tvalid = 0;
        s_axis_tdata = 32'h0000;
        
        #30;
        m_axis_tready = 1;
        #40;
        m_axis_tready = 0;
        
        #20;
        $finish;
    end

endmodule