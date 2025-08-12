module dff(
    input wire clk,
    input wire rst,  // Active high reset
    input wire d,
    output reg q
);
    // D flip-flop with synchronous reset
    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
    
endmodule
