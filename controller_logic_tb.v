module controller_logic_tb;
reg clk,a,b,e,r;
wire out;
controller_logic x1 (clk,a,b,e,out,r);
initial
begin
clk=1'b0;
end
always #5 clk=~clk;
initial 
begin 
  $dumpfile("dump.vcd");
  $dumpvars(0,controller_logic_tb);
$display("case_id | reset enable input_a input_b | out | notes");
@(negedge clk);r=0;e=0;a=0;b=0;
@(posedge clk);
#1;
$display("T01 	|%b|	|%b|	|%b|	|%b|	|%b| 	Normal inactive",r,e,a,b,out);

@(negedge clk);r=0;e=1;a=1;b=1;
@(posedge clk);
#1;
$display("T02 	|%b|	|%b|	|%b|	|%b|	|%b| 	Normal  active",r,e,a,b,out);

@(negedge clk);r=1;e=1;a=1;b=1;
@(posedge clk);
#1;
$display("T03 	|%b|	|%b|	|%b|	|%b|	|%b| 	reset mode ",r,e,a,b,out);

@(negedge clk);r=0;e=1;a=1;b=1'bx;
@(posedge clk);
#1;
  $display("T04 	|%b|	|%b|	|%b|	|%b|	|%b| 	Missing or invalid input",r,e,a,b,out);

$finish;
end
endmodule