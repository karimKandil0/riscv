module reset_counter_tb;
  reg clk;
  reg rst;
  wire [3:0] counter;

  reset_counter dut (
      .clk(clk),
      .rst(rst),
      .counter(counter)
  );

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  task check_counter;
    input [3:0] expected;
    begin
      #1;
      if (counter !== expected) begin
        $display("FAIL at time %0t: expected counter=%0d, got counter=%0d", $time, expected,
                 counter);
        $fatal(1);
      end else begin
        $display("PASS at time %0t: counter=%0d", $time, counter);
      end
    end
  endtask

  initial begin
    rst = 1;

    @(posedge clk);
    check_counter(0);

    @(posedge clk);
    check_counter(0);

    rst = 0;

    @(posedge clk);
    check_counter(1);

    @(posedge clk);
    check_counter(2);

    @(posedge clk);
    check_counter(3);

    $display("PASS: reset counter test completed");
    $finish;
  end

  initial begin
    $monitor("time=%0t rst=%b counter=%0d", $time, rst, counter);
  end

endmodule
