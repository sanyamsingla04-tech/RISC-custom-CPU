// ==================================================================
// EX/MEM Pipeline Register
// ==================================================================
// Description: Pipeline register between Execute and Memory
// Stores ALU results and control signals for memory stage
// ==================================================================

module ex_mem_reg (
    input  wire        clk,
    input  wire        rst,

    // Control signals
    input  wire        mem_to_reg_in,
    input  wire        reg_write_in,
    input  wire        mem_read_in,
    input  wire        mem_write_in,

    // Data inputs
    input  wire [15:0] alu_result_in,
    input  wire [15:0] write_data_in,     // Data to be written to memory
    input  wire [2:0]  write_reg_in,      // Destination register
    input  wire        zero_flag_in,

    // Control signal outputs
    output reg         mem_to_reg_out,
    output reg         reg_write_out,
    output reg         mem_read_out,
    output reg         mem_write_out,

    // Data outputs
    output reg  [15:0] alu_result_out,
    output reg  [15:0] write_data_out,
    output reg  [2:0]  write_reg_out,
    output reg         zero_flag_out
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Control signals
            mem_to_reg_out  <= 1'b0;
            reg_write_out   <= 1'b0;
            mem_read_out    <= 1'b0;
            mem_write_out   <= 1'b0;

            // Data
            alu_result_out  <= 16'd0;
            write_data_out  <= 16'd0;
            write_reg_out   <= 3'd0;
            zero_flag_out   <= 1'b0;
        end else begin
            // Control signals
            mem_to_reg_out  <= mem_to_reg_in;
            reg_write_out   <= reg_write_in;
            mem_read_out    <= mem_read_in;
            mem_write_out   <= mem_write_in;

            // Data
            alu_result_out  <= alu_result_in;
            write_data_out  <= write_data_in;
            write_reg_out   <= write_reg_in;
            zero_flag_out   <= zero_flag_in;
        end
    end

endmodule