//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_driver.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_driver extends uvm_driver #(andgate8_transaction);
    `uvm_component_utils(andgate8_driver)
    
    // Virtual interface handle
    virtual andgate8_interface vif;
    
    // Configuration handle
    andgate8_config cfg;
    
    // Constructor
    function new(string name = "andgate8_driver", uvm_component parent);
        super.new(name, parent);
    endfunction
    
    // Build phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        // Get configuration from config DB
        if (!uvm_config_db#(andgate8_config)::get(this, "", 
                                                  "config", cfg)) begin
            `uvm_fatal(get_type_name(), 
                      "Configuration not found in config DB")
        end
        
        // Get virtual interface from config DB
        if (!uvm_config_db#(virtual andgate8_interface)::get(this, "", 
                                                            "vif", vif)) begin
            `uvm_fatal(get_type_name(), 
                      "Virtual interface not found in config DB")
        end
        
    endfunction
    
    // Run phase
    virtual task run_phase(uvm_phase phase);
        andgate8_transaction req;
        
        // Initialize interface signals
        reset_signals();
        
        forever begin
            // Get next transaction from sequencer
            seq_item_port.get_next_item(req);
            
            // Drive the transaction
            drive_transaction(req);
            
            // Signal completion to sequencer
            seq_item_port.item_done();
        end
        
    endtask
    
    // Reset interface signals
    virtual task reset_signals();
        vif.a_i <= 8'h00;
        vif.b_i <= 8'h00;
        @(posedge vif.clk);
    endtask
    
    // Drive transaction to interface
    virtual task drive_transaction(andgate8_transaction req);
        @(posedge vif.clk);
        vif.a_i <= req.a_i;
        vif.b_i <= req.b_i;
        
        `uvm_info(get_type_name(), 
                 $sformatf("Driving: a_i=%h, b_i=%h", req.a_i, req.b_i), 
                 UVM_HIGH)
        
        // Wait for one clock cycle to allow DUT to process
        @(posedge vif.clk);
    endtask
    
endclass : andgate8_driver
