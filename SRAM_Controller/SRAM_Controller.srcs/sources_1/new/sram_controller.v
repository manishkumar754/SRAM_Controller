`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.05.2026 15:11:04
// Design Name: 
// Module Name: sram_controller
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

module sram_controller(
    input clk,
    input rst_n,

    input cs,
    input we,
    input oe,

    input [7:0] addr,
    inout [7:0] data,

    output reg ready
);

parameter IDLE  = 2'b00;
parameter READ  = 2'b01;
parameter WRITE = 2'b10;
parameter DONE  = 2'b11;

reg [1:0] state, next_state;

reg [7:0] mem [0:255];

reg [7:0] data_out;
reg output_en;

assign data = (output_en) ? data_out : 8'bz;

integer i;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        state <= IDLE;
    else
        state <= next_state;
end

always @(*)
begin
    next_state = state;

    case(state)

        IDLE:
        begin
            if(cs && we)
                next_state = WRITE;
            else if(cs && !we && oe)
                next_state = READ;
        end

        WRITE:
            next_state = DONE;

        READ:
            next_state = DONE;

        DONE:
            next_state = IDLE;

        default:
            next_state = IDLE;

    endcase
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        ready <= 0;
        output_en <= 0;
        data_out <= 0;

        for(i=0;i<256;i=i+1)
            mem[i] <= 0;
    end
    else
    begin

        case(state)

            IDLE:
            begin
                ready <= 0;
                output_en <= 0;
            end

            WRITE:
            begin
                mem[addr] <= data;
                ready <= 0;
                output_en <= 0;
            end

            READ:
            begin
                data_out <= mem[addr];
                output_en <= 1;
                ready <= 0;
            end

            DONE:
            begin
                ready <= 1;
                output_en <= 0;
            end

        endcase

    end
end

endmodule