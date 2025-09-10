//-------------------------------------------//
// This is property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_env.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_env extends uvm_env;
    `uvm_component_utils(andgate8_env)
    
    // Agent handle
    andgate8_agent agent;
    
    // Scoreboard handle
    andgate8_scoreboard sb;
    
    // Coverage collector handle
      andgate8_coverage cov;
    
    // Configuration handle
      andgate8_config cfg;
    
    // Constructor
    function new(string name = "andgate8_env", uvm_component parent);
        super.new(name, parent);
    endfunction
    
    // Build phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        // Get configuration from config DB
        if (!uvm_config_db#(andgate8_config)::get(this, "", 
                                                  "config", cfg)) begin
            `uvm_info(get_type_name(), 
                     "Config not found, using default", UVM_LOW)
            cfg = andgate8_config::type_id::create("cfg");
        end
        
        // Set configuration for child components
        uvm_config_db#(andgate8_config)::set(this, "*", "config", cfg);
        
        // Create agent
        agent = andgate8_agent::type_id::create("agent", this);
        
        // Create scoreboard
        sb = andgate8_scoreboard::type_id::create("sb", this);
        
        // Create coverage collector
        cov = andgate8_coverage::type_id::create("cov", this);
        
    endfunction
    
    // Connect phase
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        
        // Connect agent monitor to scoreboard
        agent.monitor.ap.connect(sb.analysis_export);
        
        // Connect agent monitor to coverage collector
        agent.monitor.ap.connect(cov.analysis_export);
        
    endfunction
    
    // End of elaboration phase
    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        `uvm_info(get_type_name(), "Environment build completed", 
                  UVM_LOW)
    endfunction
    
endclass : andgate8_env
