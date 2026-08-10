`timescale 1ns/1ps

module sequence_detector_tb;

    reg clk;
    reg reset;
    reg din;
    wire detected;

    // Instantiate sequence detector
    sequence_detector uut (
        .clk(clk),
        .reset(reset),
        .din(din),
        .detected(detected)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Task to send one bit
    task send_bit;
        input bit_value;
        begin
            din = bit_value;
            #10;
        end
    endtask

    initial begin

        // Generate waveform
        $dumpfile("sequence_detector.vcd");
        $dumpvars(0, sequence_detector_tb);

        // Display simulation values
        $monitor("Time = %0t | Input = %b | Detected = %b",
                 $time, din, detected);

        clk = 0;
        reset = 1;
        din = 0;

        // Reset
        #10;
        reset = 0;

        // Input: 1011
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);

        // Input: 010
        send_bit(0);
        send_bit(1);
        send_bit(0);

        // Input: 1011
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);

        // Finish simulation
        #10;
        $finish;

    end

endmodule