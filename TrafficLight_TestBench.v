module tb_traffic_light;
    reg clk, rst, timer;
    wire [2:0] light;

    // Connect to the main design
    traffic_light dut (
        .clk(clk),
        .rst(rst),
        .timer(timer),
        .light(light)
    );


    always #5 clk = ~clk;

    initial begin
        // Required for EDA Playground waveforms
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_traffic_light);

        clk = 0; rst = 1; timer = 0;

        // Print output to the console whenever something changes
        $monitor("Time=%0t | timer=%b | state=%b | light(GYR)=%b",
                 $time, timer, dut.state, light);

        #10 rst = 0;         // Turn off reset (we are in GREEN)
        #10 timer = 1;       // Signal to switch -> YELLOW
        #10 timer = 0;       // Wait in YELLOW
        #10 timer = 1;       // Signal to switch -> RED
        #10 timer = 0;       // Wait in RED
        #10 timer = 1;       // Signal to switch -> back to GREEN
        #10 timer = 0;       // Wait in GREEN

        #20 $finish;         // Stop simulation
    end
endmodule
