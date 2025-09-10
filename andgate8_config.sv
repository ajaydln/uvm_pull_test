//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_config.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_config extends uvm_object;
    `uvm_object_utils(andgate8_config)
    
    // Configuration parameters
    uvm_active_passive_enum is_active = UVM_ACTIVE;
    
    // Virtual interface handle
    virtual andgate8_interface vif;
    
    // Test configuration parameters
    int num_transactions = 10;
    bit enable_coverage = 1;
    bit enable_scoreboard = 1;
    
    // Verbosity level for components
    uvm_verbosity verbosity_level = UVM_MEDIUM;
    
    // Timing configuration
    int clock_period = 10; // in ns
    int reset_duration = 20; // in ns
    
    // Test mode selection
    typedef enum {
        RANDOM_TEST,
        DIRECTED_TEST,
        CORNER_CASE_TEST
    } test_mode_e;
    
    test_mode_e test_mode = RANDOM_TEST;
    
    // Constructor
    function new(string name = "andgate8_config");
        super.new(name);
    endfunction
    
    // Convert to string for printing
    virtual function string convert2string();
        string s;
        s = $sformatf("andgate8_config:\n");
        s = {s, $sformatf("  is_active = %s\n", 
                         is_active.name())};
        s = {s, $sformatf("  num_transactions = %0d\n", 
                         num_transactions)};
        s = {s, $sformatf("  enable_coverage = %0b\n", 
                         enable_coverage)};
        s = {s, $sformatf("  enable_scoreboard = %0b\n", 
                         enable_scoreboard)};
        s = {s, $sformatf("  verbosity_level = %s\n", 
                         verbosity_level.name())};
        s = {s, $sformatf("  clock_period = %0d ns\n", 
                         clock_period)};
        s = {s, $sformatf("  reset_duration = %0d ns\n", 
                         reset_duration)};
        s = {s, $sformatf("  test_mode = %s\n", 
                         test_mode.name())};
        return s;
    endfunction
    
    // Print configuration
    virtual function void print_config();
        `uvm_info("CONFIG", convert2string(), UVM_LOW)
    endfunction
    
endclass : andgate8_config
