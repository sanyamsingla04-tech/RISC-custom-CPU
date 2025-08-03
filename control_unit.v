// ==================================================================
// Control Unit
// ==================================================================
// Description: Generates control signals based on instruction opcode
// Implements control logic for all instruction types
// ==================================================================

module control_unit (
    input  wire [3:0] opcode,        // Instruction opcode [15:12]

    // Control signals
    output reg        reg_dst,       // Register destination select
    output reg        alu_src,       // ALU source select  
    output reg        mem_to_reg,    // Memory to register select
    output reg        reg_write,     // Register write enable
    output reg        mem_read,      // Memory read enable
    output reg        mem_write,     // Memory write enable
    output reg        branch,        // Branch signal
    output reg        jump,          // Jump signal
    output reg [1:0]  alu_op         // ALU operation type
);

    always @(*) begin
        // Default values
        reg_dst    = 1'b0;
        alu_src    = 1'b0;
        mem_to_reg = 1'b0;
        reg_write  = 1'b0;
        mem_read   = 1'b0;
        mem_write  = 1'b0;
        branch     = 1'b0;
        jump       = 1'b0;
        alu_op     = 2'b00;

        case (opcode)
            // R-Type instructions (ADD, SUB, AND, OR, XOR, SLT, SLL, SRL)
            4'b0000, 4'b0001, 4'b0010, 4'b0011, 
            4'b0100, 4'b0101, 4'b0110, 4'b0111: begin
                reg_dst    = 1'b1;  // Write to rd
                alu_src    = 1'b0;  // Use register data
                mem_to_reg = 1'b0;  // Use ALU result
                reg_write  = 1'b1;  // Enable register write
                alu_op     = 2'b00; // R-type ALU operation
            end

            // ADDI - Add Immediate
            4'b1000: begin
                reg_dst    = 1'b0;  // Write to rt
                alu_src    = 1'b1;  // Use immediate
                mem_to_reg = 1'b0;  // Use ALU result
                reg_write  = 1'b1;  // Enable register write
                alu_op     = 2'b10; // Add operation
            end

            // LW - Load Word
            4'b1001: begin
                reg_dst    = 1'b0;  // Write to rt
                alu_src    = 1'b1;  // Use immediate for address calc
                mem_to_reg = 1'b1;  // Use memory data
                reg_write  = 1'b1;  // Enable register write
                mem_read   = 1'b1;  // Enable memory read
                alu_op     = 2'b10; // Add for address calculation
            end

            // SW - Store Word
            4'b1010: begin
                alu_src    = 1'b1;  // Use immediate for address calc
                mem_write  = 1'b1;  // Enable memory write
                alu_op     = 2'b10; // Add for address calculation
            end

            // BEQ, BNE - Branch instructions
            4'b1011, 4'b1100: begin
                alu_src    = 1'b0;  // Use register data
                branch     = 1'b1;  // Enable branch
                alu_op     = 2'b01; // Subtract for comparison
            end

            // J - Jump
            4'b1101: begin
                jump       = 1'b1;  // Enable jump
            end

            // JAL - Jump and Link
            4'b1110: begin
                reg_write  = 1'b1;  // Write return address
                jump       = 1'b1;  // Enable jump
            end

            // JR - Jump Register
            4'b1111: begin
                jump       = 1'b1;  // Enable jump
            end

            default: begin
                // All signals remain at default values
            end
        endcase
    end

endmodule