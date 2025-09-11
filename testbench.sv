//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_tb_top.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//



`include "uvm_macros.svh"
import uvm_pkg::*;

// Include all UVM components in proper order
`include "andgate8_interface.sv"
`include "andgate8_transaction.sv"
`include "andgate8_config.sv"
`include "andgate8_sequence.sv"

`include "andgate8_sequencer.sv"
`include "andgate8_driver.sv"
`include "andgate8_monitor.sv"

`include "andgate8_agent.sv"

`include "andgate8_scoreboard.sv"
`include "andgate8_coverage.sv"
`include "andgate8_env.sv"

`include "andgate8_test.sv"

module andgate8_tb_top;

    // Clock and reset signals
    logic clk;
    logic rst_n;
    andgate8_config cfg;
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100MHz clock
    end
    
    // Reset generation
    initial begin
        rst_n = 0;
        #20 rst_n = 1;
    end
    
    // Interface instantiation
  andgate8_interface intf ( 
    .clk(clk),
    .rst_n(rst_n)
  );
    
    // DUT instantiation
    andgate8_dut u_dut (
        .clk(intf.clk),
        .rst_n(intf.rst_n),
        .a_i(intf.a_i),
        .b_i(intf.b_i),
        .y_o(intf.y_o)
    );
    
    // UVM testbench initialization
    initial begin
        // Set interface in config DB
        uvm_config_db#(virtual andgate8_interface)::set(null, "*", 
                                                        "vif", intf);
        
        // Create and set default configuration
          cfg = andgate8_config::type_id::create("cfg");
           cfg.vif = intf;
          uvm_config_db#(andgate8_config)::set(null, "*", "config", cfg);
        
        // Run the test
        run_test("andgate8_test");
    end
    
    // Optional: Waveform dumping for debugging
    initial begin
        $dumpfile("andgate8_tb.vcd");
        $dumpvars(0, andgate8_tb_top);
    end
    
    // Optional: Simulation timeout
    initial begin
        #100000; // 100us timeout
        `uvm_fatal("TB_TOP", "Simulation timeout reached")
    end

endmodule : andgate8_tb_top
