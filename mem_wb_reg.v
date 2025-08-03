// ==================================================================
// MEM/WB Pipeline Register
// ==================================================================
// Description: Pipeline register between Memory and Write Back
// Stores final results for register write back
// ==================================================================

module mem_wb_reg (
    input  wire        clk,
    input  wire        rst,

    // Control signals
    input  wire        mem_to_reg_in,
    input  wire        reg_write_in,

    // Data inputs
    input  wire [15:0] alu_result_in,
    input  wire [15:0] mem_data_in,
    input  wire [2:0]  write_reg_in,

    // Control signal outputs
    output reg         mem_to_reg_out,
    output reg         reg_write_out,

    // Data outputs
    output reg  [15:0] alu_result_out,
    output reg  [15:0] mem_data_out,
    output reg  [2:0]  write_reg_out
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Control signals
            mem_to_reg_out  <= 1'b0;
            reg_write_out   <= 1'b0;

            // Data
            alu_result_out  <= 16'd0;
            mem_data_out    <= 16'd0;
            write_reg_out   <= 3'd0;
        end else begin
            // Control signals
            mem_to_reg_out  <= mem_to_reg_in;
            reg_write_out   <= reg_write_in;

            // Data
            alu_result_out  <= alu_result_in;
            mem_data_out    <= mem_data_in;
            write_reg_out   <= write_reg_in;
        end
    end

endmodule