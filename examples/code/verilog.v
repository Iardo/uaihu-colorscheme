// comment
/* block comment */
`timescale 1ns / 1ps
`define DATA_WIDTH 8

module counter #(
    parameter WIDTH = `DATA_WIDTH,
    parameter MAX_COUNT = 10
) (
    input  wire             clk,
    input  wire             reset_n,
    input  wire             enable,
    output reg  [WIDTH-1:0] count,
    output wire             overflow
);

    localparam [1:0] IDLE = 2'b00, RUN = 2'b01, DONE = 2'b10;

    reg [1:0] state;
    integer index;
    wire [WIDTH-1:0] next_count;

    assign next_count = count + 1'b1;
    assign overflow = (count == MAX_COUNT) ? 1'b1 : 1'b0;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            count <= {WIDTH{1'b0}};
            state <= IDLE;
        end else if (enable && !overflow) begin
            case (state)
                IDLE:    state <= RUN;
                RUN: begin
                    count <= next_count;
                    if (count >= 8'hFF) state <= DONE;
                end
                default: state <= IDLE;
            endcase
        end
    end

    function [WIDTH-1:0] square;
        input [WIDTH-1:0] value;
        begin
            square = value * value;
        end
    endfunction

    generate
        genvar i;
        for (i = 0; i < 4; i = i + 1) begin : gen_block
            wire bit_value = count[i];
        end
    endgenerate

    initial begin
        $display("Counter started at %0t, value %d", $time, 3'd5);
        for (index = 0; index < MAX_COUNT; index = index + 1) #10;
        $finish;
    end

endmodule
