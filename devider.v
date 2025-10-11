module devider(
input wire clk_50_MHZ,
output reg clk_50_hz,
output reg [7:0]led_output,
output reg [3:0]a,
input wire reset_n
);
reg [30:0] counter;

always @(posedge clk_50_MHZ ) begin
  if(reset_n==0) begin 
   counter <= 0;
   clk_50_hz <= 0;
  end else if(counter == 30'b111111111111111111111111111111) begin
   counter <= 0;
   clk_50_hz= ~clk_50_hz;
  end else begin
   counter=counter+1'b1;
  end 
end
always @(clk_50_hz ) begin
 if (clk_50_hz == 1) begin 
  led_output <= 8'b00000000;
  a<=4'b1010;
 end else if (clk_50_hz == 0) begin 
  led_output <= 8'b00000000;
  a<=4'b0101;
 end
end

endmodule