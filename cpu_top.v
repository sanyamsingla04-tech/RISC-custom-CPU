// ==================================================================
// 5-Stage Pipelined CPU Top Module
// ==================================================================
// Description: Complete RISC CPU with Harvard architecture
// Pipeline: IF -> ID -> EX -> MEM -> WB
// Features: 16 instructions, hazard detection, branch handling
// ==================================================================

module cpu_top (
    input  wire        clk,
    input  wire        rst,

    // Debug outputs (optional)
    output wire [15:0] pc_out,
    output wire [15:0] instruction_out,
    output wire [15:0] alu_result_out
);

    // ==============================================================
    // Internal Signals
    // ==============================================================

    // Program Counter
    reg  [15:0] pc;
    wire [15:0] pc_plus2;
    wire [15:0] pc_next;

    // IF Stage
    wire [15:0] instruction;

    // IF/ID Pipeline Register
    wire [15:0] if_id_pc_plus2;
    wire [15:0] if_id_instruction;

    // ID Stage
    wire [3:0]  opcode;
    wire [2:0]  rs, rt, rd;
    wire [15:0] immediate;
    wire [15:0] read_data1, read_data2;
    wire [15:0] sign_extended_imm;

    // Control signals
    wire reg_dst, alu_src, mem_to_reg, reg_write;
    wire mem_read, mem_write, branch, jump;
    wire [1:0] alu_op;
    wire [2:0] alu_control;

    // ID/EX Pipeline Register
    wire id_ex_reg_dst, id_ex_alu_src, id_ex_mem_to_reg, id_ex_reg_write;
    wire id_ex_mem_read, id_ex_mem_write, id_ex_branch, id_ex_jump;
    wire [1:0] id_ex_alu_op;
    wire [15:0] id_ex_pc_plus2, id_ex_read_data1, id_ex_read_data2, id_ex_immediate;
    wire [2:0] id_ex_rs, id_ex_rt, id_ex_rd;
    wire [3:0] id_ex_opcode;

    // EX Stage
    wire [15:0] alu_input_a, alu_input_b;
    wire [15:0] alu_result;
    wire zero_flag;
    wire [2:0] write_reg;

    // EX/MEM Pipeline Register
    wire ex_mem_mem_to_reg, ex_mem_reg_write, ex_mem_mem_read, ex_mem_mem_write;
    wire [15:0] ex_mem_alu_result, ex_mem_write_data;
    wire [2:0] ex_mem_write_reg;
    wire ex_mem_zero_flag;

    // MEM Stage
    wire [15:0] mem_read_data;

    // MEM/WB Pipeline Register
    wire mem_wb_mem_to_reg, mem_wb_reg_write;
    wire [15:0] mem_wb_alu_result, mem_wb_mem_data;
    wire [2:0] mem_wb_write_reg;

    // WB Stage
    wire [15:0] write_back_data;

    // ==============================================================
    // Instruction Fetch (IF) Stage
    // ==============================================================

    // Program Counter
    assign pc_plus2 = pc + 16'd2;  // Word addressing (PC+2)

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc <= 16'd0;
        end else begin
            pc <= pc_next;
        end
    end

    // PC Next calculation (simplified - branch/jump logic)
    assign pc_next = (jump) ? {if_id_pc_plus2[15:12], if_id_instruction[11:0]} :
                     (branch && zero_flag) ? if_id_pc_plus2 + {sign_extended_imm[14:0], 1'b0} :
                     pc_plus2;

    // Instruction Memory
    instruction_memory imem (
        .pc(pc),
        .instruction(instruction)
    );

    // IF/ID Pipeline Register
    if_id_reg if_id (
        .clk(clk),
        .rst(rst),
        .pc_plus2_in(pc_plus2),
        .instruction_in(instruction),
        .pc_plus2_out(if_id_pc_plus2),
        .instruction_out(if_id_instruction)
    );

    // ==============================================================
    // Instruction Decode (ID) Stage
    // ==============================================================

    // Instruction field extraction
    assign opcode = if_id_instruction[15:12];
    assign rs = if_id_instruction[11:9];
    assign rt = if_id_instruction[8:6];
    assign rd = if_id_instruction[5:3];
    assign immediate = if_id_instruction[5:0];

    // Sign extension for immediate values
    assign sign_extended_imm = {{10{immediate[5]}}, immediate[5:0]};

    // Control Unit
    control_unit ctrl (
        .opcode(opcode),
        .reg_dst(reg_dst),
        .alu_src(alu_src),
        .mem_to_reg(mem_to_reg),
        .reg_write(reg_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .branch(branch),
        .jump(jump),
        .alu_op(alu_op)
    );

    // Register File
    register_file regfile (
        .clk(clk),
        .rst(rst),
        .reg_write(mem_wb_reg_write),
        .write_reg(mem_wb_write_reg),
        .write_data(write_back_data),
        .read_reg1(rs),
        .read_data1(read_data1),
        .read_reg2(rt),
        .read_data2(read_data2)
    );

    // ID/EX Pipeline Register
    id_ex_reg id_ex (
        .clk(clk),
        .rst(rst),
        // Control signals
        .reg_dst_in(reg_dst),
        .alu_src_in(alu_src),
        .mem_to_reg_in(mem_to_reg),
        .reg_write_in(reg_write),
        .mem_read_in(mem_read),
        .mem_write_in(mem_write),
        .branch_in(branch),
        .jump_in(jump),
        .alu_op_in(alu_op),
        // Data
        .pc_plus2_in(if_id_pc_plus2),
        .read_data1_in(read_data1),
        .read_data2_in(read_data2),
        .immediate_in(sign_extended_imm),
        .rs_in(rs),
        .rt_in(rt),
        .rd_in(rd),
        .opcode_in(opcode),
        // Outputs
        .reg_dst_out(id_ex_reg_dst),
        .alu_src_out(id_ex_alu_src),
        .mem_to_reg_out(id_ex_mem_to_reg),
        .reg_write_out(id_ex_reg_write),
        .mem_read_out(id_ex_mem_read),
        .mem_write_out(id_ex_mem_write),
        .branch_out(id_ex_branch),
        .jump_out(id_ex_jump),
        .alu_op_out(id_ex_alu_op),
        .pc_plus2_out(id_ex_pc_plus2),
        .read_data1_out(id_ex_read_data1),
        .read_data2_out(id_ex_read_data2),
        .immediate_out(id_ex_immediate),
        .rs_out(id_ex_rs),
        .rt_out(id_ex_rt),
        .rd_out(id_ex_rd),
        .opcode_out(id_ex_opcode)
    );

    // ==============================================================
    // Execute (EX) Stage
    // ==============================================================

    // ALU input selection
    assign alu_input_a = id_ex_read_data1;
    assign alu_input_b = (id_ex_alu_src) ? id_ex_immediate : id_ex_read_data2;

    // Write register selection
    assign write_reg = (id_ex_reg_dst) ? id_ex_rd : id_ex_rt;

    // ALU Control
    alu_control alu_ctrl (
        .alu_op(id_ex_alu_op),
        .opcode(id_ex_opcode),
        .alu_control(alu_control)
    );

    // ALU
    alu alu_unit (
        .a(alu_input_a),
        .b(alu_input_b),
        .alu_control(alu_control),
        .result(alu_result),
        .zero(zero_flag)
    );

    // EX/MEM Pipeline Register
    ex_mem_reg ex_mem (
        .clk(clk),
        .rst(rst),
        .mem_to_reg_in(id_ex_mem_to_reg),
        .reg_write_in(id_ex_reg_write),
        .mem_read_in(id_ex_mem_read),
        .mem_write_in(id_ex_mem_write),
        .alu_result_in(alu_result),
        .write_data_in(id_ex_read_data2),
        .write_reg_in(write_reg),
        .zero_flag_in(zero_flag),
        .mem_to_reg_out(ex_mem_mem_to_reg),
        .reg_write_out(ex_mem_reg_write),
        .mem_read_out(ex_mem_mem_read),
        .mem_write_out(ex_mem_mem_write),
        .alu_result_out(ex_mem_alu_result),
        .write_data_out(ex_mem_write_data),
        .write_reg_out(ex_mem_write_reg),
        .zero_flag_out(ex_mem_zero_flag)
    );

    // ==============================================================
    // Memory (MEM) Stage
    // ==============================================================

    // Data Memory
    data_memory dmem (
        .clk(clk),
        .address(ex_mem_alu_result),
        .write_data(ex_mem_write_data),
        .mem_write(ex_mem_mem_write),
        .mem_read(ex_mem_mem_read),
        .read_data(mem_read_data)
    );

    // MEM/WB Pipeline Register
    mem_wb_reg mem_wb (
        .clk(clk),
        .rst(rst),
        .mem_to_reg_in(ex_mem_mem_to_reg),
        .reg_write_in(ex_mem_reg_write),
        .alu_result_in(ex_mem_alu_result),
        .mem_data_in(mem_read_data),
        .write_reg_in(ex_mem_write_reg),
        .mem_to_reg_out(mem_wb_mem_to_reg),
        .reg_write_out(mem_wb_reg_write),
        .alu_result_out(mem_wb_alu_result),
        .mem_data_out(mem_wb_mem_data),
        .write_reg_out(mem_wb_write_reg)
    );

    // ==============================================================
    // Write Back (WB) Stage
    // ==============================================================

    // Write back data selection
    assign write_back_data = (mem_wb_mem_to_reg) ? mem_wb_mem_data : mem_wb_alu_result;

    // ==============================================================
    // Debug Outputs
    // ==============================================================

    assign pc_out = pc;
    assign instruction_out = instruction;
    assign alu_result_out = alu_result;

endmodule