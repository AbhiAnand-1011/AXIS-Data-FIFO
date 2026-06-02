`timescale 1ns / 1ps

module axi_stream_wrapper #(
    parameter data_width = 32,
    parameter fifo_depth = 16
)(
    input  wire                   clk,
    input  wire                   rst_n,

    input  wire                   s_axis_tvalid,
    output wire                   s_axis_tready,
    input  wire [data_width-1:0]  s_axis_tdata,

    output wire                   m_axis_tvalid,
    input  wire                   m_axis_tready,
    output wire [data_width-1:0]  m_axis_tdata,

    output wire [4:0]             data_count,
    output reg                    transfer_complete
);

    wire wr_en;
    wire rd_en;
    wire full;
    wire empty;
    reg [2:0] xfer_match_count;

    assign s_axis_tready = !full;
    assign wr_en = s_axis_tvalid && s_axis_tready;

    assign m_axis_tvalid = !empty;
    assign rd_en = m_axis_tvalid && m_axis_tready;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            xfer_match_count  <= 0;
            transfer_complete <= 0;
        end else begin
            if (rd_en) begin
                if (xfer_match_count < 4) begin
                    xfer_match_count <= xfer_match_count + 1;
                end
            end
            if (xfer_match_count == 4) begin
                transfer_complete <= 1;
            end
        end
    end

    sync_fifo #(
        .data_width(data_width),
        .fifo_depth(fifo_depth)
    ) fifo_core (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .data_in(s_axis_tdata),
        .rd_en(rd_en),
        .data_out(m_axis_tdata),
        .full(full),
        .empty(empty),
        .fifo_count(data_count)
    );

endmodule