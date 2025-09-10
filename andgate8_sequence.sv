//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_sequence.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_sequence extends uvm_sequence #(andgate8_transaction);
    `uvm_object_utils(andgate8_sequence)
    
    // Number of transactions to generate
    int num_trans = 10;
    
    // Constructor
    function new(string name = "andgate8_sequence");
        super.new(name);
    endfunction
    
    // Body task - main sequence logic
    virtual task body();
        andgate8_transaction req;
        
        `uvm_info(get_type_name(), 
                 $sformatf("Starting sequence with %0d transactions", 
                          num_trans), UVM_LOW)
        
        repeat(num_trans) begin
            // Create transaction
            req = andgate8_transaction::type_id::create("req");
            
            // Start item
            start_item(req);
            
            // Randomize transaction
            if (!req.randomize()) begin
                `uvm_error(get_type_name(), 
                          "Failed to randomize transaction")
            end
            
            `uvm_info(get_type_name(), 
                     $sformatf("Generated: a_i=%h, b_i=%h", 
                              req.a_i, req.b_i), UVM_HIGH)
            
            // Finish item
            finish_item(req);
        end
        
        `uvm_info(get_type_name(), "Sequence completed", UVM_LOW)
        
    endtask
    
endclass : andgate8_sequence

// Directed test sequence for specific patterns
class andgate8_directed_sequence extends andgate8_sequence;
    `uvm_object_utils(andgate8_directed_sequence)
    
    function new(string name = "andgate8_directed_sequence");
        super.new(name);
    endfunction
    
    virtual task body();
        andgate8_transaction req;
        
        `uvm_info(get_type_name(), "Starting directed sequence", UVM_LOW)
        
        // Test all zeros
        req = andgate8_transaction::type_id::create("req");
        start_item(req);
        req.a_i = 8'h00;
        req.b_i = 8'h00;
        finish_item(req);
        
        // Test all ones
        req = andgate8_transaction::type_id::create("req");
        start_item(req);
        req.a_i = 8'hFF;
        req.b_i = 8'hFF;
        finish_item(req);
        
        // Test alternating patterns
        req = andgate8_transaction::type_id::create("req");
        start_item(req);
        req.a_i = 8'hAA;
        req.b_i = 8'h55;
        finish_item(req);
        
        `uvm_info(get_type_name(), "Directed sequence completed", 
                  UVM_LOW)
        
    endtask
    
endclass : andgate8_directed_sequence
