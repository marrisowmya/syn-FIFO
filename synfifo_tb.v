module synfifo_tb();
reg clk,rst,r_en,wr_en;
reg [7:0]data_in;
wire [7:0]data_out;
wire full,empty;

Synfifo   DUT (.clk(clk),.rst(rst),.rd_en(r_en),.wr_en(wr_en),.data_in(data_in),.data_out(data_out),.full(full),.empty(empty));

always #10 clk = ~clk;

initial begin
clk=0;
rst=0;
r_en =0;
wr_en =0;
data_in =0;

#20;
rst =1;
#100;
rst = 0;

wr_en = 1;
#20;
data_in = 8'b10101001;#20;
data_in = 8'b10000100;#20;
data_in = 8'b11110000;#20;
data_in = 8'b00011110;
r_en = 1;

#500;
r_en = 0;

$display("time = %0t,rst = %0d,r_en = %0d,wr_en = %0d,data_in = %0d,data_out = %0b,full = %0b,empty = %0b" , $time ,rst,r_en,wr_en,data_in,data_out,empty,full);
#200;
$stop;
end
endmodule


