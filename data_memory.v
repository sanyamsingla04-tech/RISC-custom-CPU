// ==================================================================
// Data Memory (Harvard Architecture)
// ==================================================================
// Description: Read/Write memory for data storage
// Size: 256 x 16-bit words (512 bytes)
// ==================================================================

module data_memory (
    input  wire        clk,          // Clock
    input  wire [15:0] address,      // Memory address
    input  wire [15:0] write_data,   // Data to write
    input  wire        mem_write,    // Write enable
    input  wire        mem_read,     // Read enable
    output wire [15:0] read_data     // Data read from memory
);

    // Data memory array
    reg [15:0] memory [255:0];

    // Word address extraction
    wire [7:0] word_addr = address[8:1];

    // Initialize memory
    integer i;
    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            memory[i] = 16'd0;
        end

        // Initialize some test data
        memory[0] = 16'h1234;
        memory[1] = 16'h5678;
        memory[2] = 16'h9ABC;
        memory[3] = 16'hDEF0;
    end

    // Synchronous write
    always @(posedge clk) begin
        if (mem_write) begin
            memory[word_addr] <= write_data;
        end
    end

    // Asynchronous read
    assign read_data = (mem_read) ? memory[word_addr] : 16'd0;

endmodule