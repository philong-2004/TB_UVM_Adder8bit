`include "uvm_macros.svh"
import uvm_pkg::*;

class adder_trans extends uvm_sequence_item;
    rand bit [7:0] a;
    rand bit [7:0] b;

        bit [7:0] sum_exp;

    constraint c_valid {a inside {[0:255]}; b inside {[0:255]}; }

    function void calc_exp();
        sum_exp = a + b;
        
    endfunction

    function void display(string tag);
        $display("[%s] a= %d, b= %d, sum= %d\n",tag , a, b, sum_exp );
        
    endfunction
endclass