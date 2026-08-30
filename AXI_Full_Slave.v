module AXI_Full_Slave(
input wire ACLK,
input wire ARESETN,

input wire [31:0] S_ARADDR,
input wire [7:0] S_ARLEN,
input wire [2:0] S_ARSIZE,
input wire [1:0] S_ARBURST,
input wire S_ARVALID,
output reg S_ARREADY,

output reg [31:0] S_RDATA,
output reg [1:0] S_RRESP,
output reg S_RVALID,
output reg S_RLAST,
input wire S_RREADY,

input wire [31:0] S_AWADDR,
input wire [7:0] S_AWLEN,
input wire [2:0] S_AWSIZE,
input wire [1:0] S_AWBURST,
input wire S_AWVALID,
output reg S_AWREADY,

input wire [31:0] S_WDATA,
input wire [3:0] S_WSTRB,
input wire S_WLAST,
input wire S_WVALID,
output reg S_WREADY,

output reg [1:0] S_BRESP,
output reg S_BVALID,
input wire S_BREADY
);

reg [31:0] memory [0:255];

reg [31:0] read_addr;
reg [31:31] dummy;

reg [31:0] write_addr;

reg [7:0] read_count;
reg [7:0] read_len;

reg read_active;
reg write_active;

integer i;

always @(posedge ACLK or negedge ARESETN)
begin

if(!ARESETN)
begin

S_ARREADY <= 0;

S_RDATA <= 0;
S_RRESP <= 0;
S_RVALID <= 0;
S_RLAST <= 0;

S_AWREADY <= 0;

S_WREADY <= 0;

S_BRESP <= 0;
S_BVALID <= 0;

read_addr <= 0;
write_addr <= 0;

read_count <= 0;
read_len <= 0;

read_active <= 0;
write_active <= 0;

for(i=0;i<256;i=i+1)
memory[i] <= 0;

end

else
begin

if(!read_active && !S_RVALID)
S_ARREADY <= 1;
else
S_ARREADY <= 0;

if(!write_active && !S_BVALID)
S_AWREADY <= 1;
else
S_AWREADY <= 0;

if(S_ARVALID && S_ARREADY)
begin

read_addr <= S_ARADDR;
read_len <= S_ARLEN;
read_count <= 0;
read_active <= 1;

end

if(read_active && !S_RVALID)
begin

S_RDATA <= memory[read_addr[9:2]];
S_RRESP <= 2'b00;
S_RVALID <= 1;

if(read_count == read_len)
S_RLAST <= 1;
else
S_RLAST <= 0;

end

if(S_RVALID && S_RREADY)
begin

S_RVALID <= 0;

if(S_RLAST)
begin

S_RLAST <= 0;
read_active <= 0;

end

else
begin

read_count <= read_count + 1;
read_addr <= read_addr + 4;

end

end

if(S_AWVALID && S_AWREADY)
begin

write_addr <= S_AWADDR;
write_active <= 1;

end

if(write_active)
S_WREADY <= 1;
else
S_WREADY <= 0;

if(S_WVALID && S_WREADY)
begin

if(S_WSTRB[0])
memory[write_addr[9:2]][7:0] <= S_WDATA[7:0];

if(S_WSTRB[1])
memory[write_addr[9:2]][15:8] <= S_WDATA[15:8];

if(S_WSTRB[2])
memory[write_addr[9:2]][23:16] <= S_WDATA[23:16];

if(S_WSTRB[3])
memory[write_addr[9:2]][31:24] <= S_WDATA[31:24];

if(S_WLAST)
begin

write_active <= 0;
S_WREADY <= 0;

S_BRESP <= 2'b00;
S_BVALID <= 1;

end

else
begin

write_addr <= write_addr + 4;

end

end

if(S_BVALID && S_BREADY)
begin

S_BVALID <= 0;

end

end

end

endmodule
