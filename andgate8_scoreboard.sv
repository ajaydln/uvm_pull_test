//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_scoreboard.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(andgate8_scoreboard)
    
    // Analysis export for receiving transactions from monitor
    uvm_analysis_export #(andgate8_transaction) analysis_export;
    
    // Analysis implementation for processing transactions
    uvm_tlm_analysis_fifo #(andgate8_transaction) analysis_fifo;
    
    // Configuration handle
    andgate8_config cfg;
    
    // Counters for statistics
    int pass_count = 0;
    int fail_count = 0;
    int total_count = 0;
    
    // Constructor
    function new(string name = "andgate8_scoreboard", 
                 uvm_component parent);
        super.new(name, parent);
        analysis_export = new("analysis_export", this);
        analysis_fifo = new("analysis_fifo", this);
    endfunction
    
    // Build phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        // Get configuration from config DB
        if (!uvm_config_db#(andgate8_config)::get(this, "", 
                                                  "config", cfg)) begin
            `uvm_info(get_type_name(), 
                     "Configuration not found, using default", UVM_LOW)
        end
        
    endfunction
    
    // Connect phase
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        analysis_export.connect(analysis_fifo.analysis_export);
    endfunction
    
    // Run phase
    virtual task run_phase(uvm_phase phase);
        andgate8_transaction trans;
        
        forever begin
            // Get transaction from analysis fifo
            analysis_fifo.get(trans);
            
            // Check the transaction
            check_transaction(trans);
        end
        
    endtask
    
    // Check transaction against expected behavior
    virtual function void check_transaction(andgate8_transaction trans);
        logic [7:0] expected_y;
        
        // Calculate expected output (AND operation)
        expected_y = trans.a_i & trans.b_i;
        
        total_count++;
        
        if (trans.y_o == expected_y) begin
            pass_count++;
            `uvm_info(get_type_name(), 
                     $sformatf("PASS: a_i=%h, b_i=%h, y_o=%h, expected=%h", 
                              trans.a_i, trans.b_i, trans.y_o, expected_y), 
                     UVM_HIGH)
        end else begin
            fail_count++;
            `uvm_error(get_type_name(), 
                      $sformatf("FAIL: a_i=%h, b_i=%h, y_o=%h, expected=%h", 
                               trans.a_i, trans.b_i, trans.y_o, expected_y))
        end
        
    endfunction
    
    // Report phase - print final statistics
    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        
        `uvm_info(get_type_name(), 
                 $sformatf("Scoreboard Results:"), UVM_LOW)
        `uvm_info(get_type_name(), 
                 $sformatf("  Total Transactions: %0d", total_count), 
                 UVM_LOW)
        `uvm_info(get_type_name(), 
                 $sformatf("  Passed: %0d", pass_count), UVM_LOW)
        `uvm_info(get_type_name(), 
                 $sformatf("  Failed: %0d", fail_count), UVM_LOW)
        
        if (fail_count == 0 && total_count > 0) begin
            `uvm_info(get_type_name(), "TEST PASSED!", UVM_LOW)
        end else if (total_count == 0) begin
            `uvm_warning(get_type_name(), "No transactions received!")
        end else begin
            `uvm_error(get_type_name(), "TEST FAILED!")
        end
        
    endfunction
    
endclass : andgate8_scoreboard