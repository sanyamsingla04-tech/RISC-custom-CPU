// ==================================================================
// 16-bit Arithmetic Logic Unit (ALU)
// ==================================================================
// Description: Supports 8 operations for the RISC CPU
// Author: Generated for ECE placement project
// Date: 2025
// ==================================================================

module alu (
    input  wire [15:0] a,           // First operand
    input  wire [15:0] b,           // Second operand  
    input  wire [2:0]  alu_control, // ALU operation select
    output reg  [15:0] result,      // ALU result
    output wire        zero         // Zero flag
);

    // ALU Operations
    always @(*) begin
        case (alu_control)
            3'b000: result = a + b;                    // ADD
            3'b001: result = a - b;                    // SUB
            3'b010: result = a & b;                    // AND
            3'b011: result = a | b;                    // OR
            3'b100: result = a ^ b;                    // XOR
            3'b101: result = (a < b) ? 16'd1 : 16'd0;  // SLT (Set Less Than)
            3'b110: result = a << b[3:0];              // SLL (Shift Left Logical)
            3'b111: result = a >> b[3:0];              // SRL (Shift Right Logical)
            default: result = 16'd0;
        endcase
    end

    // Zero flag generation
    assign zero = (result == 16'd0);

endmodule