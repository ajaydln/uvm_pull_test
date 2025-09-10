//-------------------------------------------//
// This is property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_test.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_test extends uvm_test;
    `uvm_component_utils(andgate8_test)
    
    // Environment handle
    andgate8_env env;
    
    // Constructor
    function new(string name = "andgate8_test", uvm_component parent);
        super.new(name, parent);
    endfunction
    
    // Build phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        // Create environment
        env = andgate8_env::type_id::create("env", this);
        
        // Set configuration if needed
     //   uvm_config_db#(andgate8_config)::set(this, "*", 
      //                                        "config", cfg);
    endfunction
    
    // Connect phase
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction
    
    // Run phase
    virtual task run_phase(uvm_phase phase);
        andgate8_sequence seq;
        
        phase.raise_objection(this);
        
        `uvm_info(get_type_name(), "Starting andgate8_test", UVM_LOW)
        
        // Create and start sequence
        seq = andgate8_sequence::type_id::create("seq");
        seq.start(env.agent.sequencer);
        
        // Add delay before ending test
        #1000;
        
        `uvm_info(get_type_name(), "Ending andgate8_test", UVM_LOW)
        
        phase.drop_objection(this);
    endtask
    
    // End of elaboration phase
    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        uvm_top.print_topology();
    endfunction
    
endclass : andgate8_test
