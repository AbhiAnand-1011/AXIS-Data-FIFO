`timescale 1ns / 1ps

module sync_fifo #(
    parameter data_width = 32,
    parameter fifo_depth = 16 
)(
    input  wire                   clk,
    input  wire                   rst_n,
    input  wire                   wr_en,
    input  wire [data_width-1:0]  data_in,
    input  wire                   rd_en,
    output reg  [data_width-1:0]  data_out,
    output wire                   full,
    output wire                   empty,
    output reg  [4:0]             fifo_count
);

    localparam addr_width = 4; 

    reg [data_width-1:0] mem [0:fifo_depth-1];
    reg [addr_width:0] wr_ptr; 
    reg [addr_width:0] rd_ptr; 

    assign empty = (wr_ptr == rd_ptr);
    
    assign full = (wr_ptr[addr_width] != rd_ptr[addr_width]) && 
                  (wr_ptr[addr_width-1:0] == rd_ptr[addr_width-1:0]);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr     <= 0;
            rd_ptr     <= 0;
            data_out   <= 0;
            fifo_count <= 0;
        end else begin
            if (wr_en && !full) begin
                mem[wr_ptr[addr_width-1:0]] <= data_in;
                wr_ptr <= wr_ptr + 1;
            end
            if (rd_en && !empty) begin
                data_out <= mem[rd_ptr[addr_width-1:0]];
                rd_ptr <= rd_ptr + 1;
            end

            case ({wr_en && !full, rd_en && !empty})
                2'b10: fifo_count <= fifo_count + 1;
                2'b01: fifo_count <= fifo_count - 1;
                default: fifo_count <= fifo_count;
            endcase
        end
    end

endmodule