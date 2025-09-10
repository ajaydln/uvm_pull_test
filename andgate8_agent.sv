//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_agent.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_agent extends uvm_agent;
    `uvm_component_utils(andgate8_agent)
    
    // Agent components
    andgate8_driver    driver;
    andgate8_monitor   monitor;
    andgate8_sequencer sequencer;
    
    // Configuration handle
    andgate8_config cfg;
    
    // Constructor
    function new(string name = "andgate8_agent", uvm_component parent);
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
        
        // Create monitor (always present)
        monitor = andgate8_monitor::type_id::create("monitor", this);
        
        // Create driver and sequencer only if agent is active
        if (cfg.is_active == UVM_ACTIVE) begin
            driver = andgate8_driver::type_id::create("driver", this);
            sequencer = andgate8_sequencer::type_id::create("sequencer", 
                                                           this);
        end
        
    endfunction
    
    // Connect phase
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        
        // Connect driver and sequencer if agent is active
        if (cfg.is_active == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
        
    endfunction
    
    // End of elaboration phase
    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        `uvm_info(get_type_name(), "Agent build completed", UVM_LOW)
    endfunction
    
endclass : andgate8_agent
