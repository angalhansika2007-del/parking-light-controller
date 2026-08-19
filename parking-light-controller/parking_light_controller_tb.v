`timescale 1ns/1ps

module parking_light_controller_tb;

    reg clk;
    reg reset;
    reg car_entry;
    reg car_exit;

    wire entry_light;
    wire exit_light;

    parking_light_controller uut (
        .clk(clk),
        .reset(reset),
        .car_entry(car_entry),
        .car_exit(car_exit),
        .entry_light(entry_light),
        .exit_light(exit_light)
    );

    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | Entry Sensor=%b | Exit Sensor=%b | Entry Light=%b | Exit Light=%b",
                 $time, car_entry, car_exit, entry_light, exit_light);

        clk       = 1'b0;
        reset     = 1'b1;
        car_entry = 1'b0;
        car_exit  = 1'b0;

        #10;
        reset = 1'b0;

 
        #10;
        car_entry = 1'b1;

        #10;
        car_entry = 1'b0;

  
        #10;
        car_exit = 1'b1;

        #10;
        car_exit = 1'b0;

    
        #10;
        car_entry = 1'b1;
        car_exit  = 1'b1;

        #10;
        car_entry = 1'b0;
        car_exit  = 1'b0;

        #10;
        $finish;
    end

endmodule