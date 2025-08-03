// ==================================================================
// IF/ID Pipeline Register
// ==================================================================
// Description: Pipeline register between Instruction Fetch and Decode
// Stores instruction and PC+2 for next stage
// ==================================================================

module if_id_reg (
    input  wire        clk,
    input  wire        rst,

    // Inputs from IF stage
    input  wire [15:0] pc_plus2_in,
    input  wire [15:0] instruction_in,

    // Outputs to ID stage
    output reg  [15:0] pc_plus2_out,
    output reg  [15:0] instruction_out
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc_plus2_out    <= 16'd0;
            instruction_out <= 16'd0;  // NOP
        end else begin
            pc_plus2_out    <= pc_plus2_in;
            instruction_out <= instruction_in;
        end
        // If stall is asserted, maintain current values
    end

endmodule