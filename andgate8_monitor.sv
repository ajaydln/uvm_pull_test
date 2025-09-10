//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_monitor.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_monitor extends uvm_monitor;
    `uvm_component_utils(andgate8_monitor)
    
    // Virtual interface handle
    virtual andgate8_interface vif;
    
    // Configuration handle
    andgate8_config cfg;
    
    // Analysis port for broadcasting transactions
    uvm_analysis_port #(andgate8_transaction) ap;
    
    // Constructor
    function new(string name = "andgate8_monitor", uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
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
        andgate8_transaction trans;
        
        forever begin
            // Wait for valid transaction
            @(posedge vif.clk);
            
            // Create new transaction
            trans = andgate8_transaction::type_id::create("trans");
            
            // Sample interface signals
            trans.a_i = vif.a_i;
            trans.b_i = vif.b_i;
            trans.y_o = vif.y_o;
            
            // Add timestamp
            trans.timestamp = $time;
            
            `uvm_info(get_type_name(), 
                     $sformatf("Monitored: a_i=%h, b_i=%h, y_o=%h at %0t", 
                              trans.a_i, trans.b_i, trans.y_o, trans.timestamp), 
                     UVM_HIGH)
            
            // Broadcast transaction via analysis port
            ap.write(trans);
        end
        
    endtask
    
endclass : andgate8_monitor
