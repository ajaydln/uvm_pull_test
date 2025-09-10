// Code your design here
//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_dut.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

module andgate8_dut (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [7:0]  a_i,
    input  logic [7:0]  b_i,
    output logic [7:0]  y_o
);

    // Internal signal for registered output
    logic [7:0] y_next;
    
    // Combinational AND operation
    always_comb begin
        y_next = a_i & b_i;
    end
    
    // Sequential output register
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            y_o <= 8'h00;
        end else begin
            y_o <= y_next;
        end
    end

endmodule : andgate8_dut
