`timescale 1ns/1ps
module tb;
reg a,b,carry_in;
wire sum,carry_out;

full_adder dut(.a(a),.b(b),.carry_in(carry_in),.sum(sum),.carry_out(carry_out));

initial begin
    $dumpfile("waves.vcd");
    $dumpvars(0,tb);

    $display("t | a b cin | sum cout");
    $display ("-------------");
    //cin=0

    a=0; b=0; carry_in=0; #10;
    $display ("%2t | %b %b %b | %b  %b " ,$time,a,b,carry_in,sum,carry_out);

    a=0; b=1; carry_in=0; #10;
   $display ("%2t | %b %b %b | %b  %b " ,$time,a,b,carry_in,sum,carry_out);
    a=1; b=0; carry_in=0; #10;
    $display ("%2t | %b %b %b | %b  %b" ,$time,a,b,carry_in,sum,carry_out);

    a=1; b=1; carry_in=0; #10;
    $display ("%2t | %b %b %b | %b  %b" ,$time,a,b,carry_in,sum,carry_out);

      //cin=1

    a=0; b=0; carry_in=1; #10;
    $display ("%2t | %b %b %b | %b  %b" ,$time,a,b,carry_in,sum,carry_out);

    a=0; b=1; carry_in=1; #10;
   $display ("%2t | %b %b %b | %b  %b" ,$time,a,b,carry_in,sum,carry_out);
   
    a=1; b=0; carry_in=1; #10;
    $display ("%2t | %b %b %b | %b  %b" ,$time,a,b,carry_in,sum,carry_out);

    a=1; b=1; carry_in=1; #10;
    $display ("%2t | %b %b %b | %b  %b" ,$time,a,b,carry_in,sum,carry_out);
    
    $finish;
end
endmodule