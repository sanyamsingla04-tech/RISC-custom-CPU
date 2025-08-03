// ==================================================================
// ID/EX Pipeline Register
// ==================================================================
// Description: Pipeline register between Decode and Execute
// Stores all control signals and data for execution stage
// ==================================================================

module id_ex_reg (
    input  wire        clk,
    input  wire        rst,

    // Control signals
    input  wire        reg_dst_in,
    input  wire        alu_src_in,
    input  wire        mem_to_reg_in,
    input  wire        reg_write_in,
    input  wire        mem_read_in,
    input  wire        mem_write_in,
    input  wire        branch_in,
    input  wire        jump_in,
    input  wire [1:0]  alu_op_in,

    // Data inputs
    input  wire [15:0] pc_plus2_in,
    input  wire [15:0] read_data1_in,
    input  wire [15:0] read_data2_in,
    input  wire [15:0] immediate_in,
    input  wire [2:0]  rs_in,
    input  wire [2:0]  rt_in,
    input  wire [2:0]  rd_in,
    input  wire [3:0]  opcode_in,

    // Control signal outputs
    output reg         reg_dst_out,
    output reg         alu_src_out,
    output reg         mem_to_reg_out,
    output reg         reg_write_out,
    output reg         mem_read_out,
    output reg         mem_write_out,
    output reg         branch_out,
    output reg         jump_out,
    output reg  [1:0]  alu_op_out,

    // Data outputs
    output reg  [15:0] pc_plus2_out,
    output reg  [15:0] read_data1_out,
    output reg  [15:0] read_data2_out,
    output reg  [15:0] immediate_out,
    output reg  [2:0]  rs_out,
    output reg  [2:0]  rt_out,
    output reg  [2:0]  rd_out,
    output reg  [3:0]  opcode_out
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Control signals
            reg_dst_out     <= 1'b0;
            alu_src_out     <= 1'b0;
            mem_to_reg_out  <= 1'b0;
            reg_write_out   <= 1'b0;
            mem_read_out    <= 1'b0;
            mem_write_out   <= 1'b0;
            branch_out      <= 1'b0;
            jump_out        <= 1'b0;
            alu_op_out      <= 2'b00;

            // Data
            pc_plus2_out    <= 16'd0;
            read_data1_out  <= 16'd0;
            read_data2_out  <= 16'd0;
            immediate_out   <= 16'd0;
            rs_out          <= 3'd0;
            rt_out          <= 3'd0;
            rd_out          <= 3'd0;
            opcode_out      <= 4'd0;
        end else begin
            // Control signals
            reg_dst_out     <= reg_dst_in;
            alu_src_out     <= alu_src_in;
            mem_to_reg_out  <= mem_to_reg_in;
            reg_write_out   <= reg_write_in;
            mem_read_out    <= mem_read_in;
            mem_write_out   <= mem_write_in;
            branch_out      <= branch_in;
            jump_out        <= jump_in;
            alu_op_out      <= alu_op_in;

            // Data
            pc_plus2_out    <= pc_plus2_in;
            read_data1_out  <= read_data1_in;
            read_data2_out  <= read_data2_in;
            immediate_out   <= immediate_in;
            rs_out          <= rs_in;
            rt_out          <= rt_in;
            rd_out          <= rd_in;
            opcode_out      <= opcode_in;
        end
    end

endmodule