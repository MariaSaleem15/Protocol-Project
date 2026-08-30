module AXI_Full_Master(
input wire ACLK,
input wire ARESETN,

input wire READ_START,
input wire [31:0] READ_ADDR,
input wire [7:0] READ_LEN,
output reg READ_BUSY,
output reg [31:0] READ_DATA,
output reg READ_VALID,
output reg READ_LAST,
input wire READ_READY,
output reg READ_DONE,

input wire WRITE_START,
input wire [31:0] WRITE_ADDR,
input wire [7:0] WRITE_LEN,
input wire [31:0] WRITE_DATA,
input wire WRITE_VALID,
input wire WRITE_LAST,
output wire WRITE_READY,
output reg WRITE_BUSY,
output reg WRITE_DONE,
output reg [1:0] WRITE_RESP,

output reg [31:0] M_ARADDR,
output reg [7:0] M_ARLEN,
output reg [2:0] M_ARSIZE,
output reg [1:0] M_ARBURST,
output reg M_ARVALID,
input wire M_ARREADY,

input wire [31:0] M_RDATA,
input wire [1:0] M_RRESP,
input wire M_RVALID,
input wire M_RLAST,
output reg M_RREADY,

output reg [31:0] M_AWADDR,
output reg [7:0] M_AWLEN,
output reg [2:0] M_AWSIZE,
output reg [1:0] M_AWBURST,
output reg M_AWVALID,
input wire M_AWREADY,

output reg [31:0] M_WDATA,
output reg [3:0] M_WSTRB,
output reg M_WLAST,
output reg M_WVALID,
input wire M_WREADY,

input wire [1:0] M_BRESP,
input wire M_BVALID,
output reg M_BREADY
);

localparam IDLE=4'd0;
localparam READ_ADDR_STATE=4'd1;
localparam READ_DATA_STATE=4'd2;
localparam WRITE_ADDR_STATE=4'd3;
localparam WRITE_DATA_STATE=4'd4;
localparam WRITE_RESP_STATE=4'd5;

reg [3:0] state;

reg aw_done;
reg w_done;

assign WRITE_READY = WRITE_BUSY && !M_WVALID;

always @(posedge ACLK or negedge ARESETN)
begin

if(!ARESETN)
begin

state <= IDLE;

READ_BUSY <= 0;
READ_DATA <= 0;
READ_VALID <= 0;
READ_LAST <= 0;
READ_DONE <= 0;

WRITE_BUSY <= 0;
WRITE_DONE <= 0;
WRITE_RESP <= 0;

M_ARADDR <= 0;
M_ARLEN <= 0;
M_ARSIZE <= 3'b010;
M_ARBURST <= 2'b01;
M_ARVALID <= 0;
M_RREADY <= 0;

M_AWADDR <= 0;
M_AWLEN <= 0;
M_AWSIZE <= 3'b010;
M_AWBURST <= 2'b01;
M_AWVALID <= 0;

M_WDATA <= 0;
M_WSTRB <= 4'b1111;
M_WLAST <= 0;
M_WVALID <= 0;

M_BREADY <= 0;

aw_done <= 0;
w_done <= 0;

end

else
begin

READ_DONE <= 0;
WRITE_DONE <= 0;

case(state)

IDLE:
begin

READ_BUSY <= 0;
WRITE_BUSY <= 0;

READ_VALID <= 0;
READ_LAST <= 0;

M_ARVALID <= 0;
M_RREADY <= 0;

M_AWVALID <= 0;
M_WVALID <= 0;
M_BREADY <= 0;

aw_done <= 0;
w_done <= 0;

if(READ_START)
begin

READ_BUSY <= 1;

M_ARADDR <= READ_ADDR;
M_ARLEN <= READ_LEN - 1;
M_ARSIZE <= 3'b010;
M_ARBURST <= 2'b01;
M_ARVALID <= 1;

state <= READ_ADDR_STATE;

end

else if(WRITE_START)
begin

WRITE_BUSY <= 1;

M_AWADDR <= WRITE_ADDR;
M_AWLEN <= WRITE_LEN - 1;
M_AWSIZE <= 3'b010;
M_AWBURST <= 2'b01;
M_AWVALID <= 1;

state <= WRITE_ADDR_STATE;

end

end

READ_ADDR_STATE:
begin

if(M_ARVALID && M_ARREADY)
begin

M_ARVALID <= 0;
M_RREADY <= 1;

state <= READ_DATA_STATE;

end

end

READ_DATA_STATE:
begin

if(M_RVALID && M_RREADY)
begin

READ_DATA <= M_RDATA;
READ_VALID <= 1;
READ_LAST <= M_RLAST;

if(READ_READY)
begin

READ_VALID <= 0;

if(M_RLAST)
begin

READ_LAST <= 0;
M_RREADY <= 0;
READ_BUSY <= 0;
READ_DONE <= 1;

state <= IDLE;

end

end

end

end

WRITE_ADDR_STATE:
begin

if(M_AWVALID && M_AWREADY)
begin

M_AWVALID <= 0;
aw_done <= 1;

end

if(WRITE_VALID && !M_WVALID)
begin

M_WDATA <= WRITE_DATA;
M_WSTRB <= 4'b1111;
M_WLAST <= WRITE_LAST;
M_WVALID <= 1;

end

if(M_WVALID && M_WREADY)
begin

M_WVALID <= 0;
w_done <= 1;

if(M_WLAST)
begin

M_WLAST <= 0;

end

else
begin

w_done <= 0;

end

end

if(aw_done && w_done)
begin

M_BREADY <= 1;

state <= WRITE_RESP_STATE;

end

end

WRITE_DATA_STATE:
begin

if(M_WVALID && M_WREADY)
begin

M_WVALID <= 0;

if(M_WLAST)
begin

M_WLAST <= 0;
w_done <= 1;
end

end

if(aw_done && w_done)
begin

M_BREADY <= 1;
state <= WRITE_RESP_STATE;
end

end

WRITE_RESP_STATE:
begin

if(M_BVALID && M_BREADY)
begin

WRITE_RESP <= M_BRESP;
M_BREADY <= 0;
WRITE_BUSY <= 0;
WRITE_DONE <= 1;

state <= IDLE;

end

end

default:
begin

state <= IDLE;

end

endcase

end

end

endmodule
