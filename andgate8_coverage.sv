//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_coverage.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_coverage extends uvm_subscriber #(andgate8_transaction);
    `uvm_component_utils(andgate8_coverage)
    
    // Configuration handle
    andgate8_config cfg;
    
    // Coverage group for input combinations
    covergroup andgate8_cg;
        
        // Cover all possible values of a_i
        cp_a_i: coverpoint trans.a_i {
            bins zero = {8'h00};
            bins all_ones = {8'hFF};
            bins low_nibble = {[8'h01:8'h0F]};
            bins high_nibble = {[8'hF0:8'hFE]};
            bins mid_range = {[8'h10:8'hEF]};
        }
        
        // Cover all possible values of b_i
        cp_b_i: coverpoint trans.b_i {
            bins zero = {8'h00};
            bins all_ones = {8'hFF};
            bins low_nibble = {[8'h01:8'h0F]};
            bins high_nibble = {[8'hF0:8'hFE]};
            bins mid_range = {[8'h10:8'hEF]};
        }
        
        // Cover output values
        cp_y_o: coverpoint trans.y_o {
            bins zero = {8'h00};
            bins all_ones = {8'hFF};
            bins partial = {[8'h01:8'hFE]};
        }
        
        // Cross coverage for input combinations
        cross_a_b: cross cp_a_i, cp_b_i;
        
        // Cross coverage for input-output relationship
        cross_io: cross cp_a_i, cp_b_i, cp_y_o;
        
    endgroup
    
    // Functional coverage for specific patterns
    covergroup pattern_cg;
        
        // Cover alternating bit patterns
        cp_alternating: coverpoint {trans.a_i, trans.b_i} {
            bins alt_aa_55 = {16'hAA55};
            bins alt_55_aa = {16'h55AA};
            bins alt_cc_33 = {16'hCC33};
            bins alt_33_cc = {16'h33CC};
        }
        
        // Cover boundary conditions
        cp_boundaries: coverpoint {trans.a_i, trans.b_i} {
            bins both_zero = {16'h0000};
            bins both_max = {16'hFFFF};
            bins one_zero_one_max = {16'h00FF};
            bins one_max_one_zero = {16'hFF00};
        }
        
    endgroup
    
    // Transaction handle for coverage sampling
    andgate8_transaction trans;
    
    // Constructor
    function new(string name = "andgate8_coverage", 
                 uvm_component parent);
        super.new(name, parent);
        andgate8_cg = new();
        pattern_cg = new();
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
    
    // Write method - called when transaction is received
    virtual function void write(andgate8_transaction t);
        trans = t;
        
        // Sample coverage only if enabled in config
        if (cfg != null && cfg.enable_coverage) begin
            andgate8_cg.sample();
            pattern_cg.sample();
            
            `uvm_info(get_type_name(), 
                     $sformatf("Coverage sampled for: %s", 
                              trans.convert2string()), UVM_HIGH)
        end
        
    endfunction
    
    // Report phase - print coverage statistics
    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        
        `uvm_info(get_type_name(), 
                 $sformatf("Functional Coverage Report:"), UVM_LOW)
        `uvm_info(get_type_name(), 
                 $sformatf("  Overall Coverage: %0.2f%%", 
                          andgate8_cg.get_coverage()), UVM_LOW)
        `uvm_info(get_type_name(), 
                 $sformatf("  Pattern Coverage: %0.2f%%", 
                          pattern_cg.get_coverage()), UVM_LOW)
        
    endfunction
    
endclass : andgate8_coverage
