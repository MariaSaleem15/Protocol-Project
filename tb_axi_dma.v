`timescale 1ns/1ps

module tb_axi_dma;

reg clk;
reg rst;

reg READ_START;
reg [31:0] READ_ADDR;
reg [7:0] READ_LEN;
wire READ_BUSY;
wire [31:0] READ_DATA;
wire READ_VALID;
wire READ_LAST;
wire READ_DONE;
reg READ_READY;

reg WRITE_START;
reg [31:0] WRITE_ADDR;
reg [7:0] WRITE_LEN;
reg [31:0] WRITE_DATA;
reg WRITE_VALID;
reg WRITE_LAST;
wire WRITE_READY;
wire WRITE_BUSY;
wire WRITE_DONE;
wire [1:0] WRITE_RESP;

wire [31:0] M_ARADDR;
wire [7:0] M_ARLEN;
wire [2:0] M_ARSIZE;
wire [1:0] M_ARBURST;
wire M_ARVALID;
wire M_ARREADY;

wire [31:0] M_RDATA;
wire [1:0] M_RRESP;
wire M_RVALID;
wire M_RLAST;
wire M_RREADY;

wire [31:0] M_AWADDR;
wire [7:0] M_AWLEN;
wire [2:0] M_AWSIZE;
wire [1:0] M_AWBURST;
wire M_AWVALID;
wire M_AWREADY;

wire [31:0] M_WDATA;
wire [3:0] M_WSTRB;
wire M_WLAST;
wire M_WVALID;
wire M_WREADY;

wire [1:0] M_BRESP;
wire M_BVALID;
wire M_BREADY;

wire [31:0] S_ARADDR;
wire [7:0] S_ARLEN;
wire [2:0] S_ARSIZE;
wire [1:0] S_ARBURST;
wire S_ARVALID;
wire S_ARREADY;

wire [31:0] S_RDATA;
wire [1:0] S_RRESP;
wire S_RVALID;
wire S_RLAST;
wire S_RREADY;

wire [31:0] S_AWADDR;
wire [7:0] S_AWLEN;
wire [2:0] S_AWSIZE;
wire [1:0] S_AWBURST;
wire S_AWVALID;
wire S_AWREADY;

wire [31:0] S_WDATA;
wire [3:0] S_WSTRB;
wire S_WLAST;
wire S_WVALID;
wire S_WREADY;

wire [1:0] S_BRESP;
wire S_BVALID;
wire S_BREADY;

integer i;
integer errors;

AXI_Full_Master master(
.ACLK(clk),
.ARESETN(rst),

.READ_START(READ_START),
.READ_ADDR(READ_ADDR),
.READ_LEN(READ_LEN),
.READ_BUSY(READ_BUSY),
.READ_DATA(READ_DATA),
.READ_VALID(READ_VALID),
.READ_LAST(READ_LAST),
.READ_READY(READ_READY),
.READ_DONE(READ_DONE),

.WRITE_START(WRITE_START),
.WRITE_ADDR(WRITE_ADDR),
.WRITE_LEN(WRITE_LEN),
.WRITE_DATA(WRITE_DATA),
.WRITE_VALID(WRITE_VALID),
.WRITE_LAST(WRITE_LAST),
.WRITE_READY(WRITE_READY),
.WRITE_BUSY(WRITE_BUSY),
.WRITE_DONE(WRITE_DONE),
.WRITE_RESP(WRITE_RESP),

.M_ARADDR(M_ARADDR),
.M_ARLEN(M_ARLEN),
.M_ARSIZE(M_ARSIZE),
.M_ARBURST(M_ARBURST),
.M_ARVALID(M_ARVALID),
.M_ARREADY(M_ARREADY),

.M_RDATA(M_RDATA),
.M_RRESP(M_RRESP),
.M_RVALID(M_RVALID),
.M_RLAST(M_RLAST),
.M_RREADY(M_RREADY),

.M_AWADDR(M_AWADDR),
.M_AWLEN(M_AWLEN),
.M_AWSIZE(M_AWSIZE),
.M_AWBURST(M_AWBURST),
.M_AWVALID(M_AWVALID),
.M_AWREADY(M_AWREADY),

.M_WDATA(M_WDATA),
.M_WSTRB(M_WSTRB),
.M_WLAST(M_WLAST),
.M_WVALID(M_WVALID),
.M_WREADY(M_WREADY),

.M_BRESP(M_BRESP),
.M_BVALID(M_BVALID),
.M_BREADY(M_BREADY)
);

AXI_Full_Slave slave(
.ACLK(clk),
.ARESETN(rst),

.S_ARADDR(S_ARADDR),
.S_ARLEN(S_ARLEN),
.S_ARSIZE(S_ARSIZE),
.S_ARBURST(S_ARBURST),
.S_ARVALID(S_ARVALID),
.S_ARREADY(S_ARREADY),

.S_RDATA(S_RDATA),
.S_RRESP(S_RRESP),
.S_RVALID(S_RVALID),
.S_RLAST(S_RLAST),
.S_RREADY(S_RREADY),

.S_AWADDR(S_AWADDR),
.S_AWLEN(S_AWLEN),
.S_AWSIZE(S_AWSIZE),
.S_AWBURST(S_AWBURST),
.S_AWVALID(S_AWVALID),
.S_AWREADY(S_AWREADY),

.S_WDATA(S_WDATA),
.S_WSTRB(S_WSTRB),
.S_WLAST(S_WLAST),
.S_WVALID(S_WVALID),
.S_WREADY(S_WREADY),

.S_BRESP(S_BRESP),
.S_BVALID(S_BVALID),
.S_BREADY(S_BREADY)
);

AXI_Interconnect interconnect(

.M_ARADDR(M_ARADDR),
.M_ARLEN(M_ARLEN),
.M_ARSIZE(M_ARSIZE),
.M_ARBURST(M_ARBURST),
.M_ARVALID(M_ARVALID),
.M_ARREADY(M_ARREADY),

.M_RDATA(M_RDATA),
.M_RRESP(M_RRESP),
.M_RVALID(M_RVALID),
.M_RLAST(M_RLAST),
.M_RREADY(M_RREADY),

.M_AWADDR(M_AWADDR),
.M_AWLEN(M_AWLEN),
.M_AWSIZE(M_AWSIZE),
.M_AWBURST(M_AWBURST),
.M_AWVALID(M_AWVALID),
.M_AWREADY(M_AWREADY),

.M_WDATA(M_WDATA),
.M_WSTRB(M_WSTRB),
.M_WLAST(M_WLAST),
.M_WVALID(M_WVALID),
.M_WREADY(M_WREADY),

.M_BRESP(M_BRESP),
.M_BVALID(M_BVALID),
.M_BREADY(M_BREADY),

.S_ARADDR(S_ARADDR),
.S_ARLEN(S_ARLEN),
.S_ARSIZE(S_ARSIZE),
.S_ARBURST(S_ARBURST),
.S_ARVALID(S_ARVALID),
.S_ARREADY(S_ARREADY),

.S_RDATA(S_RDATA),
.S_RRESP(S_RRESP),
.S_RVALID(S_RVALID),
.S_RLAST(S_RLAST),
.S_RREADY(S_RREADY),

.S_AWADDR(S_AWADDR),
.S_AWLEN(S_AWLEN),
.S_AWSIZE(S_AWSIZE),
.S_AWBURST(S_AWBURST),
.S_AWVALID(S_AWVALID),
.S_AWREADY(S_AWREADY),

.S_WDATA(S_WDATA),
.S_WSTRB(S_WSTRB),
.S_WLAST(S_WLAST),
.S_WVALID(S_WVALID),
.S_WREADY(S_WREADY),

.S_BRESP(S_BRESP),
.S_BVALID(S_BVALID),
.S_BREADY(S_BREADY)
);

always #5 clk = ~clk;

task reset_dut;
begin

rst = 0;

READ_START = 0;
READ_ADDR = 0;
READ_LEN = 0;
READ_READY = 1;

WRITE_START = 0;
WRITE_ADDR = 0;
WRITE_LEN = 0;
WRITE_DATA = 0;
WRITE_VALID = 0;
WRITE_LAST = 0;

#20;

rst = 1;

#20;

end
endtask

task do_read;
input [31:0] addr;
input [7:0] len;

begin

$display("READ BURST");
$display("ADDRESS = %h",addr);
$display("BEATS = %d",len);

@(posedge clk);

READ_ADDR <= addr;
READ_LEN <= len;
READ_START <= 1;

@(posedge clk);

READ_START <= 0;

wait(READ_DONE);

$display("READ COMPLETE");

end
endtask

task do_write;
input [31:0] addr;
input [7:0] len;

integer j;

begin

$display("");
$display("WRITE BURST");
$display("ADDRESS = %h",addr);
$display("BEATS = %d",len);

@(posedge clk);

WRITE_ADDR <= addr;
WRITE_LEN <= len;
WRITE_START <= 1;

@(posedge clk);

WRITE_START <= 0;

for(j=0;j<len;j=j+1)
begin

@(posedge clk);

while(!WRITE_READY)
@(posedge clk);

WRITE_DATA <= 32'hA0000000 + j;

if(j == len-1)
WRITE_LAST <= 1;
else
WRITE_LAST <= 0;

WRITE_VALID <= 1;

@(posedge clk);

while(!WRITE_READY)
@(posedge clk);

WRITE_VALID <= 0;
WRITE_LAST <= 0;

end

wait(WRITE_DONE);

$display("WRITE COMPLETE");
$display("BRESP = %b",WRITE_RESP);

end
endtask

initial
begin

errors = 0;

clk = 0;

reset_dut;

$display("AXI DMA TESTBENCH");

slave.memory[0] = 32'h11111111;
slave.memory[1] = 32'h22222222;
slave.memory[2] = 32'h33333333;
slave.memory[3] = 32'h44444444;
slave.memory[4] = 32'h55555555;
slave.memory[5] = 32'h66666666;
slave.memory[6] = 32'h77777777;
slave.memory[7] = 32'h88888888;
slave.memory[8] = 32'h99999999;
slave.memory[9] = 32'hAAAAAAAA;
slave.memory[10] = 32'hBBBBBBBB;
slave.memory[11] = 32'hCCCCCCCC;
slave.memory[12] = 32'hDDDDDDDD;
slave.memory[13] = 32'hEEEEEEEE;
slave.memory[14] = 32'h12345678;
slave.memory[15] = 32'h87654321;

do_read(32'h00000000,1);

#20;

do_read(32'h00000000,4);

#20;

do_read(32'h00000000,8);

#20;

do_read(32'h00000000,16);

#20;

do_write(32'h00000100,1);

#20;

do_write(32'h00000120,4);

#20;

do_write(32'h00000140,8);

#20;

do_write(32'h00000180,16);

#20;

$display("CHECKING WRITE DATA");

for(i=0;i<16;i=i+1)
begin

if(slave.memory[64+i] !== 32'hA0000000+i)
begin

$display("ERROR ADDRESS %h DATA %h",32'h00000100+(i*4),slave.memory[64+i]);

errors = errors + 1;

end

else
begin

$display("PASS ADDRESS %h DATA %h",32'h00000100+(i*4),slave.memory[64+i]);

end

end

if(errors == 0)
$display("AXI TEST PASSED");
else
$display("AXI TEST FAILED");

$display("ERRORS = %d",errors);

#50;

$finish;

end

endmodule
