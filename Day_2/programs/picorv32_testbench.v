
`timescale 1 ns / 1 ps

module picorv32_testbench;

    reg clk = 0;
    reg resetn = 0;

    wire trap;

    always #5 clk = ~clk;

    wire mem_valid;
    wire mem_instr;
    reg mem_ready = 0;

    wire [31:0] mem_addr;
    wire [31:0] mem_wdata;
    wire [3:0] mem_wstrb;
    reg [31:0] mem_rdata = 0;

    localparam MEM_SIZE = 4 * 1024 * 1024;
    localparam RESULT_ADDR = 32'h10000000;

    reg [31:0] memory [0:MEM_SIZE/4-1];

    reg [31:0] result = 0;
    reg result_written = 0;

    integer i;

    initial begin
        // Initialize RAM
        for (i = 0; i < MEM_SIZE/4; i = i + 1)
            memory[i] = 32'h00000000;

        // Load compiled RV32I firmware
        $readmemh("firmware32.hex", memory);

        repeat (10) @(posedge clk);
        resetn <= 1;
    end

    picorv32 #(
        .COMPRESSED_ISA(0),
        .PROGADDR_RESET(32'h00000000)
    ) uut (
        .clk(clk),
        .resetn(resetn),
        .trap(trap),

        .mem_valid(mem_valid),
        .mem_instr(mem_instr),
        .mem_ready(mem_ready),
        .mem_addr(mem_addr),
        .mem_wdata(mem_wdata),
        .mem_wstrb(mem_wstrb),
        .mem_rdata(mem_rdata),

        .irq(32'b0),
        .pcpi_wr(1'b0),
        .pcpi_rd(32'b0),
        .pcpi_wait(1'b0),
        .pcpi_ready(1'b0)
    );

    // Memory interface
    always @(posedge clk) begin
        mem_ready <= 0;

        if (mem_valid && !mem_ready) begin
            mem_ready <= 1;

            if (mem_addr < MEM_SIZE) begin

                if (|mem_wstrb) begin
                    if (mem_wstrb[0])
                        memory[mem_addr >> 2][7:0] <= mem_wdata[7:0];

                    if (mem_wstrb[1])
                        memory[mem_addr >> 2][15:8] <= mem_wdata[15:8];

                    if (mem_wstrb[2])
                        memory[mem_addr >> 2][23:16] <= mem_wdata[23:16];

                    if (mem_wstrb[3])
                        memory[mem_addr >> 2][31:24] <= mem_wdata[31:24];
                end
                else begin
                    mem_rdata <= memory[mem_addr >> 2];
                end
            end

            // Capture result from memory-mapped output address
            else if (mem_addr == RESULT_ADDR && |mem_wstrb) begin
                result <= mem_wdata;
                result_written <= 1;
            end
        end
    end

    // Verify CPU result
    initial begin
        wait(result_written);
        #1;

        $display("--------------------------------");
        $display("PicoRV32 CPU Verification");
        $display("Result address : 0x%08h", RESULT_ADDR);
        $display("CPU result     : %0d", result);
        $display("Expected result: 45");

        if (result == 45)
            $display("STATUS: PASS");
        else
            $display("STATUS: FAIL");

        $display("--------------------------------");
        $finish;
    end

    // Simulation timeout
    initial begin
        repeat (200000) @(posedge clk);
        $display("STATUS: TIMEOUT");
        $finish;
    end

endmodule

