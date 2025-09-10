//-------------------------------------------//
// This is the property of Zilika
//Project Name: zilika_andgate8tb
//File Name: andgate8_transaction.sv
//Author: Surya
//Date: 2025-09-09
//Version: 1.0
//-------------------------------------------//

class andgate8_transaction extends uvm_sequence_item;
    `uvm_object_utils(andgate8_transaction)
    
    // Transaction fields
    rand logic [7:0] a_i;
    rand logic [7:0] b_i;
    logic [7:0] y_o;
    
    // Timestamp for debugging
    time timestamp;
    
    // Constraints for randomization
 //   constraint valid_inputs {
        // No specific constraints needed for AND gate
        // All 8-bit values are valid
   // }
    
    // Constructor
    function new(string name = "andgate8_transaction");
        super.new(name);
    endfunction
    
    // Convert to string for printing
    virtual function string convert2string();
        return $sformatf("a_i=0x%02h, b_i=0x%02h, y_o=0x%02h, time=%0t", 
                         a_i, b_i, y_o, timestamp);
    endfunction
    
    // Copy function
    virtual function void do_copy(uvm_object rhs);
        andgate8_transaction rhs_trans;
        
        if (!$cast(rhs_trans, rhs)) begin
            `uvm_fatal(get_type_name(), "Cast failed in do_copy")
        end
        
        super.do_copy(rhs);
        this.a_i = rhs_trans.a_i;
        this.b_i = rhs_trans.b_i;
        this.y_o = rhs_trans.y_o;
        this.timestamp = rhs_trans.timestamp;
    endfunction
    
    // Compare function
    virtual function bit do_compare(uvm_object rhs, 
                                   uvm_comparer comparer);
        andgate8_transaction rhs_trans;
        
        if (!$cast(rhs_trans, rhs)) begin
            return 0;
        end
        
        return (super.do_compare(rhs, comparer) &&
                (this.a_i == rhs_trans.a_i) &&
                (this.b_i == rhs_trans.b_i) &&
                (this.y_o == rhs_trans.y_o));
    endfunction
    
    // Print function
    virtual function void do_print(uvm_printer printer);
        super.do_print(printer);
        printer.print_field_int("a_i", a_i, 8, UVM_HEX);
        printer.print_field_int("b_i", b_i, 8, UVM_HEX);
        printer.print_field_int("y_o", y_o, 8, UVM_HEX);
        printer.print_time("timestamp", timestamp);
    endfunction
    
endclass : andgate8_transaction
