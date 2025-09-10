//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_interface.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

interface andgate8_interface (
    input logic clk,
    input logic rst_n
);

    // DUT signals
    logic [7:0] a_i;
    logic [7:0] b_i;
    logic [7:0] y_o;
    
    // Clocking block for driver
    clocking driver_cb @(posedge clk);
        default input #1ns output #1ns;
        output a_i;
        output b_i;
        input  y_o;
    endclocking
    
    // Clocking block for monitor
    clocking monitor_cb @(posedge clk);
        default input #1ns;
        input a_i;
        input b_i;
        input y_o;
    endclocking
    
    // Modport for driver
    modport driver_mp (
        clocking driver_cb,
        input clk,
        input rst_n
    );
    
    // Modport for monitor
    modport monitor_mp (
        clocking monitor_cb,
        input clk,
        input rst_n
    );
    
    // Modport for DUT connection
    modport dut_mp (
        input  clk,
        input  rst_n,
        input  a_i,
        input  b_i,
        output y_o
    );
    
    /* Assertions for protocol checking
    property reset_check;
        @(posedge clk) !rst_n |-> ##1 (y_o == 8'h00);
    endproperty
    
    assert property (reset_check) else 
        $error("Reset assertion failed: y_o should be 0 after reset");
    
    // Functional assertion for AND gate behavior
    property and_gate_check;
        @(posedge clk) rst_n |-> ##1 (y_o == (a_i & b_i));
    endproperty
    
    assert property (and_gate_check) else 
        $error("AND gate assertion failed: y_o != (a_i & b_i)");*/

endinterface : andgate8_interface
