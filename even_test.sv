`timescale 1ns/1ps

module test;
  event f1, f2;

  // P1: wait f1 -> delay 10 -> trigger f2
  task automatic P1;
    forever begin
      $display("At %0t, proc P1 enter.", $time);
      @f1;
      #10;
      -> f2;
      $display("At %0t, proc P1 exit.", $time);
    end
  endtask

  // P2: wait f2 -> delay 20 -> trigger f1
  task automatic P2;
    forever begin
      $display("At %0t, proc P2 enter.", $time);
      @f2;
      #20;
      -> f1;
      $display("At %0t, proc P2 exit.", $time);
    end
  endtask

  initial begin
    fork
      P1();
      P2();
      begin
        #10;
        -> f1;
        // -> f2;   
      end
    join_none

    $display("Main proc: at %0t, back to main proc.", $time);

    #100;
    $finish;
  end
endmodule
