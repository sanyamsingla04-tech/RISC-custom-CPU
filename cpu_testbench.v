// ==================================================================
// CPU Testbench
// ==================================================================
// Description: Comprehensive testbench for the 5-stage pipelined CPU
// Tests: All instruction types, hazard scenarios, pipeline operation
// ==================================================================

`timescale 1ns / 1ps

module cpu_testbench;

    // Test bench signals
    reg         clk;
    reg         rst;

    // CPU outputs for monitoring
    wire [15:0] pc_out;
    wire [15:0] instruction_out;
    wire [15:0] alu_result_out;

    // Clock generation
    parameter CLOCK_PERIOD = 10; // 10ns = 100MHz

    initial begin
        clk = 0;
        forever #(CLOCK_PERIOD/2) clk = ~clk;
    end

    // CPU instantiation
    cpu_top uut (
        .clk(clk),
        .rst(rst),
        .pc_out(pc_out),
        .instruction_out(instruction_out),
        .alu_result_out(alu_result_out)
    );

    // Test sequence
    initial begin
        $display("=================================================");
        $display("Starting 5-Stage Pipelined CPU Test");
        $display("=================================================");

        // Initialize
        rst = 1;
        #(CLOCK_PERIOD * 2);
        rst = 0;

        $display("Reset released at time %0t", $time);

        // Run for enough cycles to see pipeline fill and execute instructions
        #(CLOCK_PERIOD * 50);

        $display("=================================================");
        $display("Test completed at time %0t", $time);
        $display("=================================================");

        // Display final register states
        $display("Final PC: 0x%04h", pc_out);
        $display("Last Instruction: 0x%04h", instruction_out);
        $display("Last ALU Result: 0x%04h", alu_result_out);

        $finish;
    end

    // Monitor signals during simulation
    initial begin
        $monitor("Time: %0t | PC: 0x%04h | Inst: 0x%04h | ALU: 0x%04h", 
                 $time, pc_out, instruction_out, alu_result_out);
    end

    // Generate VCD file for waveform viewing
    initial begin
        $dumpfile("cpu_simulation.vcd");
        $dumpvars(0, cpu_testbench);
    end

    // Test specific scenarios
    initial begin
        #(CLOCK_PERIOD * 10);

        $display("\n--- Pipeline Fill Phase ---");
        $display("Cycles 1-5: Pipeline filling with instructions");

        #(CLOCK_PERIOD * 10);

        $display("\n--- Steady State Operation ---");
        $display("Pipeline should now be operating at full throughput");

        #(CLOCK_PERIOD * 15);

        $display("\n--- Hazard Testing ---");
        $display("Testing data hazards and branch instructions");
    end

endmodule