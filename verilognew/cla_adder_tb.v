
module cla_adder_tb;
    reg clk;
    reg [3:0] a, b;
    wire [3:0] sum;
    wire cout;
    
    
    cla_adder uut (
        .clk(clk),
        .a(a),
        .b(b),
        .sum(sum),
        .cout(cout)
    );
    initial begin
        clk = 0;
        forever #50 clk = ~clk;
    end
    
    initial begin
        
        $dumpfile("cla_adder.vcd");
        $dumpvars(0, cla_adder_tb);
   
        a = 0;
        b = 0;
        #100;
        
      
        a = 4'b0001; b = 4'b0001; // 1 + 1 = 2
        #100;
        
     
        a = 4'b1111; b = 4'b0001; // 15 + 1 = 0 
        #100;
        
  
        a = 4'b1010; b = 4'b0101; // 10 + 5 = 15
        #100;
        
  
        a = 4'b0000; b = 4'b1111; // 0 + 15 = 15
        #100;

        a = 4'b1111; b = 4'b1111; // 15 + 15 = 30 
        #100;
        
       
        #100;
        
        $finish;
    end
endmodule
