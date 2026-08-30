module AXI_Interconnect(

input wire [31:0] M_ARADDR,
input wire [7:0] M_ARLEN,
input wire [2:0] M_ARSIZE,
input wire [1:0] M_ARBURST,
input wire M_ARVALID,
output wire M_ARREADY,

output wire [31:0] M_RDATA,
output wire [1:0] M_RRESP,
output wire M_RVALID,
output wire M_RLAST,
input wire M_RREADY,

input wire [31:0] M_AWADDR,
input wire [7:0] M_AWLEN,
input wire [2:0] M_AWSIZE,
input wire [1:0] M_AWBURST,
input wire M_AWVALID,
output wire M_AWREADY,

input wire [31:0] M_WDATA,
input wire [3:0] M_WSTRB,
input wire M_WLAST,
input wire M_WVALID,
output wire M_WREADY,

output wire [1:0] M_BRESP,
output wire M_BVALID,
input wire M_BREADY,


output wire [31:0] S_ARADDR,
output wire [7:0] S_ARLEN,
output wire [2:0] S_ARSIZE,
output wire [1:0] S_ARBURST,
output wire S_ARVALID,
input wire S_ARREADY,

input wire [31:0] S_RDATA,
input wire [1:0] S_RRESP,
input wire S_RVALID,
input wire S_RLAST,
output wire S_RREADY,

output wire [31:0] S_AWADDR,
output wire [7:0] S_AWLEN,
output wire [2:0] S_AWSIZE,
output wire [1:0] S_AWBURST,
output wire S_AWVALID,
input wire S_AWREADY,

output wire [31:0] S_WDATA,
output wire [3:0] S_WSTRB,
output wire S_WLAST,
output wire S_WVALID,
input wire S_WREADY,

input wire [1:0] S_BRESP,
input wire S_BVALID,
output wire S_BREADY
);


assign S_ARADDR = M_ARADDR;
assign S_ARLEN = M_ARLEN;
assign S_ARSIZE = M_ARSIZE;
assign S_ARBURST = M_ARBURST;
assign S_ARVALID = M_ARVALID;
assign M_ARREADY = S_ARREADY;


assign M_RDATA = S_RDATA;
assign M_RRESP = S_RRESP;
assign M_RVALID = S_RVALID;
assign M_RLAST = S_RLAST;
assign S_RREADY = M_RREADY;


assign S_AWADDR = M_AWADDR;
assign S_AWLEN = M_AWLEN;
assign S_AWSIZE = M_AWSIZE;
assign S_AWBURST = M_AWBURST;
assign S_AWVALID = M_AWVALID;
assign M_AWREADY = S_AWREADY;


assign S_WDATA = M_WDATA;
assign S_WSTRB = M_WSTRB;
assign S_WLAST = M_WLAST;
assign S_WVALID = M_WVALID;
assign M_WREADY = S_WREADY;


assign M_BRESP = S_BRESP;
assign M_BVALID = S_BVALID;
assign S_BREADY = M_BREADY;

endmodule
