module tb_project;

reg clk;
reg rst;

reg PSEL;
reg PENABLE;
reg PWRITE;
reg [7:0] PADDR;
reg [31:0] PWDATA;

wire [31:0] PRDATA;
wire PREADY;
wire PSLVERR;

wire busy;
wire done;
wire error;

wire read_start;
wire [31:0] read_addr;
wire [7:0] read_len;

wire read_busy;
wire [31:0] read_data;
wire read_valid;
wire read_last;
wire read_done;

wire write_start;
wire [31:0] write_addr;
wire [7:0] write_len;
wire [31:0] write_data;
wire write_valid;
wire write_last;

wire write_busy;
wire write_ready;
wire write_done;
wire [1:0] write_resp;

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

reg [31:0] source_data [0:15];

integer i;
integer pass_count;
integer fail_count;

DMA_Controller dma(
.clk(clk),
.rst(rst),

.PSEL(PSEL),
.PENABLE(PENABLE),
.PWRITE(PWRITE),
.PADDR(PADDR),
.PWDATA(PWDATA),
.PRDATA(PRDATA),
.PREADY(PREADY),
.PSLVERR(PSLVERR),

.busy(busy),
.done(done),
.error(error),

.read_start(read_start),
.read_addr(read_addr),
.read_len(read_len),

.read_busy(read_busy),
.read_data(read_data),
.read_valid(read_valid),
.read_last(read_last),
.read_done(read_done),

.write_start(write_start),
.write_addr(write_addr),
.write_len(write_len),
.write_data(write_data),
.write_valid(write_valid),
.write_last(write_last),

.write_busy(write_busy),
.write_ready(write_ready),
.write_done(write_done),
.write_resp(write_resp)
);

AXI_Full_Master master(
.ACLK(clk),
.ARESETN(rst),

.READ_START(read_start),
.READ_ADDR(read_addr),
.READ_LEN(read_len),

.READ_BUSY(read_busy),
.READ_DATA(read_data),
.READ_VALID(read_valid),
.READ_LAST(read_last),
.READ_READY(1'b1),
.READ_DONE(read_done),

.WRITE_START(write_start),
.WRITE_ADDR(write_addr),
.WRITE_LEN(write_len),
.WRITE_DATA(write_data),
.WRITE_VALID(write_valid),
.WRITE_LAST(write_last),
.WRITE_READY(write_ready),

.WRITE_BUSY(write_busy),
.WRITE_DONE(write_done),
.WRITE_RESP(write_resp),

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

always #5 clk = ~clk;

task apb_write;

input [7:0] addr;
input [31:0] data;

begin

@(posedge clk);

PSEL <= 1;
PWRITE <= 1;
PADDR <= addr;
PWDATA <= data;
PENABLE <= 0;

@(posedge clk);

PENABLE <= 1;

@(posedge clk);

PSEL <= 0;
PWRITE <= 0;
PENABLE <= 0;
PADDR <= 0;
PWDATA <= 0;

end

endtask

initial
begin

clk = 0;
rst = 0;

PSEL = 0;
PENABLE = 0;
PWRITE = 0;
PADDR = 0;
PWDATA = 0;

pass_count = 0;
fail_count = 0;

#20;

rst = 1;

#20;

$display("MAIN PROJECT TEST");
$display("APB + DMA + FULL AXI + INTERCONNECT");
$display("INITIALIZING SOURCE MEMORY");

for(i=0;i<16;i=i+1)
begin

source_data[i] = 32'h10000000 + i;

slave.memory[8+i] = source_data[i];

slave.memory[64+i] = 32'h00000000;

$display("SOURCE[%0d] = %h",i,slave.memory[8+i]);

end

$display("CONFIGURING DMA");

apb_write(8'h00,32'h00000020);

$display("SOURCE ADDRESS = 00000020");

apb_write(8'h04,32'h00000100);

$display("DESTINATION ADDRESS = 00000100");

apb_write(8'h08,32'd16);

$display("TRANSFER LENGTH = 16 BEATS");

apb_write(8'h0C,32'd4);

$display("BURST SIZE = 4 BYTES");

$display("");
$display("STARTING DMA");

apb_write(8'h10,32'h00000001);

wait(busy);

$display("DMA BUSY = %b",busy);

wait(done);

#20;

$display("DMA TRANSFER FINISHED");

$display("BUSY  = %b",busy);
$display("DONE  = %b",done);
$display("ERROR = %b",error);

$display("CHECKING DESTINATION MEMORY");

for(i=0;i<16;i=i+1)
begin

$display("BEAT %0d : SOURCE = %h DESTINATION = %h",i,source_data[i],slave.memory[64+i]);

if(source_data[i] == slave.memory[64+i])
begin

$display("PASS");

pass_count = pass_count + 1;

end

else
begin

$display("FAIL");

fail_count = fail_count + 1;

end

end

$display("FINAL RESULT");

$display("PASS COUNT = %0d",pass_count);
$display("FAIL COUNT = %0d",fail_count);

if((pass_count == 16) && (fail_count == 0) && !error)
begin
$display("PROJECT TEST PASSED");
end
else
begin
$display("PROJECT TEST FAILED");
end

#20;

$finish;

end

endmodule
