// comment
/* block comment */
`timescale 1ns / 1ps
`include "defs.svh"
`define DATA_WIDTH 8

package example_pkg;
    typedef enum logic [1:0] { IDLE, RUN, DONE } state_t;
    typedef struct packed {
        logic [7:0] data;
        logic       valid;
    } packet_t;
    localparam int MAX_COUNT = 10;
endpackage

interface bus_if #(parameter WIDTH = 8) (input logic clk);
    logic [WIDTH-1:0] data;
    logic             valid, ready;
    modport master (output data, valid, input ready);
    modport slave  (input data, valid, output ready);
endinterface

module counter
    import example_pkg::*;
#(
    parameter int WIDTH = `DATA_WIDTH
) (
    input  logic             clk,
    input  logic             reset_n,
    input  logic             enable,
    output logic [WIDTH-1:0] count,
    output logic             overflow
);

    state_t state;

    function automatic logic [WIDTH-1:0] square(input logic [WIDTH-1:0] value);
        return value * value;
    endfunction

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            count <= '0;
            state <= IDLE;
        end else if (enable && !overflow) begin
            unique case (state)
                IDLE:    state <= RUN;
                RUN: begin
                    count <= count + 1'b1;
                    if (count >= 8'hFF) state <= DONE;
                end
                default: state <= IDLE;
            endcase
        end
    end

    always_comb overflow = (count == MAX_COUNT);

    assert property (@(posedge clk) disable iff (!reset_n) enable |-> ##1 count > 0)
        else $error("Counter stalled at %0t", $time);

endmodule

class Transaction;
    rand bit [7:0] data;
    randc int unsigned index;
    constraint valid_range { data inside {[1:100]}; index < MAX_COUNT; }

    virtual function void print();
        $display("data=%0d index=%0d", data, index);
    endfunction
endclass

program test;
    initial begin
        Transaction tr = new();
        repeat (MAX_COUNT) begin
            void'(tr.randomize());
            tr.print();
        end
        $finish;
    end
endprogram
