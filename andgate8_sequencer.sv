//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_sequencer.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_sequencer extends uvm_sequencer #(andgate8_transaction);
    `uvm_component_utils(andgate8_sequencer)
    
    // Configuration handle
    andgate8_config cfg;
    
    // Constructor
    function new(string name = "andgate8_sequencer", 
                 uvm_component parent);
        super.new(name, parent);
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
    
    // End of elaboration phase
    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        `uvm_info(get_type_name(), "Sequencer build completed", 
                  UVM_LOW)
    endfunction
    
endclass : andgate8_sequencer
