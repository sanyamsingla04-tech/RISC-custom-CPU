// ==================================================================
// 16-bit Register File
// ==================================================================
// Description: 8 general-purpose registers with dual-port read
// Features: R0 hardwired to zero, synchronous write
// ==================================================================

module register_file (
    input  wire        clk,              // Clock
    input  wire        rst,              // Reset

    // Write port
    input  wire        reg_write,        // Write enable
    input  wire [2:0]  write_reg,        // Write register address
    input  wire [15:0] write_data,       // Write data

    // Read port 1
    input  wire [2:0]  read_reg1,        // Read register 1 address
    output wire [15:0] read_data1,       // Read data 1

    // Read port 2  
    input  wire [2:0]  read_reg2,        // Read register 2 address
    output wire [15:0] read_data2        // Read data 2
);

    // Register array: 8 registers x 16 bits
    reg [15:0] registers [7:0];

    integer i;

    // Initialize registers
    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            registers[i] = 16'd0;
        end
    end

    // Synchronous write
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1) begin
                registers[i] <= 16'd0;
            end
        end else if (reg_write && write_reg != 3'd0) begin
            // R0 is hardwired to zero, cannot be written
            registers[write_reg] <= write_data;
        end
    end

    // Asynchronous read
    assign read_data1 = (read_reg1 == 3'd0) ? 16'd0 : registers[read_reg1];
    assign read_data2 = (read_reg2 == 3'd0) ? 16'd0 : registers[read_reg2];

endmodule