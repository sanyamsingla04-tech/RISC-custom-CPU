// ==================================================================
// ALU Control Unit
// ==================================================================
// Description: Generates specific ALU operation from ALUOp and opcode
// Maps instruction types to ALU control signals
// ==================================================================

module alu_control (
    input  wire [1:0] alu_op,        // ALU operation type from control unit
    input  wire [3:0] opcode,        // Instruction opcode
    output reg  [2:0] alu_control    // ALU control signal
);

    always @(*) begin
        case (alu_op)
            2'b00: begin // R-Type instructions
                case (opcode)
                    4'b0000: alu_control = 3'b000; // ADD
                    4'b0001: alu_control = 3'b001; // SUB
                    4'b0010: alu_control = 3'b010; // AND
                    4'b0011: alu_control = 3'b011; // OR
                    4'b0100: alu_control = 3'b100; // XOR
                    4'b0101: alu_control = 3'b101; // SLT
                    4'b0110: alu_control = 3'b110; // SLL
                    4'b0111: alu_control = 3'b111; // SRL
                    default: alu_control = 3'b000; // Default to ADD
                endcase
            end

            2'b01: begin // Branch instructions (subtract for comparison)
                alu_control = 3'b001; // SUB
            end

            2'b10: begin // Load/Store and immediate instructions (add)
                alu_control = 3'b000; // ADD
            end

            default: begin
                alu_control = 3'b000; // Default to ADD
            end
        endcase
    end

endmodule