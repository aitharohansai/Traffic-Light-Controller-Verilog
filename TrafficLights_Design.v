module traffic_light (
    input  clk,          // Clock signal
    input  rst,          // Reset signal (starts the light at Green)
    input  timer,        // Goes to 1 when it's time to switch lights
    output reg [2:0] light // 3-bit output: [Green, Yellow, Red]
);

    parameter GREEN  = 2'b00;
    parameter YELLOW = 2'b01;
    parameter RED    = 2'b10;

    // Variables to hold the current state and next state
    reg [1:0] state, next_state;

    // PROCESS 1: Memory (Updates state on clock edge)
    always @(posedge clk) begin
        if (rst)
            state <= GREEN;
        else
            state <= next_state;
    end

    // PROCESS 2: Next-State Logic (Decides which state is next)
    always @(*) begin
        if (timer == 1) begin
            if (state == GREEN)       
              next_state = YELLOW;
            else if (state == YELLOW) 
              next_state = RED;
            else                      
              next_state = GREEN;
        end
        else begin
            next_state = state; // Stay in the same state if timer is 0
        end
    end

    // PROCESS 3: Output Logic (Turns on the right light for each state)
    always @(*) begin
        if (state == GREEN)       light = 3'b100; // Green ON
        else if (state == YELLOW) light = 3'b010; // Yellow ON
        else                      light = 3'b001; // Red ON
    end

endmodule
