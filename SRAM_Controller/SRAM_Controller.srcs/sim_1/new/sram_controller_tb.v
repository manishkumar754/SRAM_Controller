`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.05.2026 15:31:56
// Design Name: 
// Module Name: sram_controller_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module sram_controller_tb;

reg clk;
reg rst_n;

reg cs;
reg we;
reg oe;

reg [7:0] addr;

reg  [7:0] data_drv;
reg  data_drv_en;

wire [7:0] data;
wire ready;

assign data = data_drv_en ? data_drv : 8'bz;

sram_controller dut(
    .clk(clk),
    .rst_n(rst_n),
    .cs(cs),
    .we(we),
    .oe(oe),
    .addr(addr),
    .data(data),
    .ready(ready)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst_n = 0;

    cs = 0;
    we = 0;
    oe = 0;

    addr = 0;

    data_drv = 0;
    data_drv_en = 0;

    #20;
    rst_n = 1;

    //-------------------------------------------------
    // WRITE 0x55 to address 0x10
    //-------------------------------------------------

    @(posedge clk);

    addr = 8'h10;
    data_drv = 8'h55;
    data_drv_en = 1;

    cs = 1;
    we = 1;
    oe = 0;

    @(posedge clk);

    cs = 0;
    we = 0;
    data_drv_en = 0;

    //-------------------------------------------------
    // WRITE 0xAA to address 0x20
    //-------------------------------------------------

    @(posedge clk);

    addr = 8'h20;
    data_drv = 8'hAA;
    data_drv_en = 1;

    cs = 1;
    we = 1;
    oe = 0;

    @(posedge clk);

    cs = 0;
    we = 0;
    data_drv_en = 0;

    //-------------------------------------------------
    // READ address 0x10
    //-------------------------------------------------

    @(posedge clk);

    addr = 8'h10;
    cs = 1;
    we = 0;
    oe = 1;

    @(posedge clk);

    $display("Read Addr 10 = %h", data);

    cs = 0;
    oe = 0;

    //-------------------------------------------------
    // READ address 0x20
    //-------------------------------------------------

    @(posedge clk);

    addr = 8'h20;
    cs = 1;
    we = 0;
    oe = 1;

    @(posedge clk);

    $display("Read Addr 20 = %h", data);

    cs = 0;
    oe = 0;

    #50;
    $finish;
end

endmodule