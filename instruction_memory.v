// ==================================================================
// Instruction Memory (Harvard Architecture)
// ==================================================================
// Description: Read-only memory for storing program instructions
// Size: 256 x 16-bit words (512 bytes)
// ==================================================================

module instruction_memory (
    input  wire [15:0] pc,           // Program counter (word address)
    output wire [15:0] instruction   // Instruction output
);

    // Instruction memory array
    reg [15:0] memory [255:0];

    // Word address extraction (PC/2 for word addressing)
    wire [7:0] word_addr = pc[8:1];

    // Initialize with sample program
    integer i;
    initial begin
        // Sample program - you can modify this
        memory[0]  = 16'b1000_001_010_000101; // ADDI R2, R1, 5
        memory[1]  = 16'b0000_001_010_011_000; // ADD  R3, R1, R2
        memory[2]  = 16'b1001_011_100_000000; // LW   R4, 0(R3)
        memory[3]  = 16'b1010_001_100_000001; // SW   R4, 1(R1)
        memory[4]  = 16'b1011_001_010_000010; // BEQ  R1, R2, 2
        memory[5]  = 16'b1101_000000001000;   // J    8
        memory[6]  = 16'b0001_011_100_101_000; // SUB  R5, R3, R4
        memory[7]  = 16'b1111_101_000_000_000; // JR   R5

        // Initialize remaining memory to NOPs or zeros
        for (i = 8; i < 256; i = i + 1) begin
            memory[i] = 16'b0000_000_000_000_000; // NOP equivalent
        end
    end

    // Asynchronous read
    assign instruction = memory[word_addr];

endmodule