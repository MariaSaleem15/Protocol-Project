module DMA_Controller(
input wire clk,
input wire rst,

input wire PSEL,
input wire PENABLE,
input wire PWRITE,
input wire [7:0] PADDR,
input wire [31:0] PWDATA,
output reg [31:0] PRDATA,
output reg PREADY,
output reg PSLVERR,

output reg busy,
output reg done,
output reg error,

output reg read_start,
output reg [31:0] read_addr,
output reg [7:0] read_len,

input wire read_busy,
input wire [31:0] read_data,
input wire read_valid,
input wire read_last,
output wire read_ready,
input wire read_done,

output reg write_start,
output reg [31:0] write_addr,
output reg [7:0] write_len,
output reg [31:0] write_data,
output reg write_valid,
output reg write_last,

input wire write_busy,
input wire write_ready,
input wire write_done,
input wire [1:0] write_resp
);

localparam IDLE=4'd0;
localparam READ_START_STATE=4'd1;
localparam READ_WAIT=4'd2;
localparam WRITE_START_STATE=4'd3;
localparam WRITE_DATA_STATE=4'd4;
localparam WRITE_WAIT=4'd5;
localparam NEXT_STATE=4'd6;
localparam DONE_STATE=4'd7;

reg [3:0] state;

reg [31:0] src_addr;
reg [31:0] dst_addr;

reg [31:0] transfer_len;
reg [31:0] burst_size;

reg [31:0] remaining;

reg [7:0] current_burst;

reg [7:0] read_count;
reg [7:0] write_count;

reg [31:0] data_buffer [0:15];

assign read_ready = 1'b1;

integer i;

always @(posedge clk or negedge rst)
begin

if(!rst)
begin

state <= IDLE;

PRDATA <= 0;
PREADY <= 0;
PSLVERR <= 0;

busy <= 0;
done <= 0;
error <= 0;

read_start <= 0;
read_addr <= 0;
read_len <= 0;

write_start <= 0;
write_addr <= 0;
write_len <= 0;
write_data <= 0;
write_valid <= 0;
write_last <= 0;

src_addr <= 0;
dst_addr <= 0;
transfer_len <= 0;
burst_size <= 4;

remaining <= 0;
current_burst <= 0;

read_count <= 0;
write_count <= 0;

for(i=0;i<16;i=i+1)
data_buffer[i] <= 0;

end

else
begin

PREADY <= 0;
PSLVERR <= 0;

read_start <= 0;
write_start <= 0;

case(state)

IDLE:
begin

busy <= 0;
done <= 0;
write_valid <= 0;
write_last <= 0;

if(PSEL && PENABLE && PWRITE)
begin

PREADY <= 1;

case(PADDR)

8'h00:
src_addr <= PWDATA;

8'h04:
dst_addr <= PWDATA;

8'h08:
transfer_len <= PWDATA;

8'h0C:
burst_size <= PWDATA;

8'h10:
begin

if(PWDATA[0])
begin

remaining <= transfer_len;
busy <= 1;
error <= 0;

state <= READ_START_STATE;

end

end

default:
PSLVERR <= 1;

endcase

end

end

READ_START_STATE:
begin

busy <= 1;

if(remaining > 16)
current_burst <= 16;
else
current_burst <= remaining[7:0];

read_addr <= src_addr;

if(remaining > 16)
read_len <= 16;
else
read_len <= remaining[7:0];

read_count <= 0;

read_start <= 1;

state <= READ_WAIT;

end

READ_WAIT:
begin

if(read_valid && read_ready)
begin

data_buffer[read_count] <= read_data;

if(read_last)
begin

write_count <= 0;

state <= WRITE_START_STATE;

end

else
begin

read_count <= read_count + 1;

end

end

end

WRITE_START_STATE:
begin

write_addr <= dst_addr;

if(current_burst == 0)
write_len <= 1;
else
write_len <= current_burst;

write_count <= 0;

write_start <= 1;

state <= WRITE_DATA_STATE;

end

WRITE_DATA_STATE:
begin

if(!write_valid)
begin

write_data <= data_buffer[write_count];

write_valid <= 1;

if(write_count == current_burst-1)
write_last <= 1;
else
write_last <= 0;

end

if(write_valid && write_ready)
begin

write_valid <= 0;

if(write_count == current_burst-1)
begin

write_last <= 0;

state <= WRITE_WAIT;

end

else
begin

write_count <= write_count + 1;

end

end

end

WRITE_WAIT:
begin

write_valid <= 0;
write_last <= 0;

if(write_done)
begin

if(write_resp != 2'b00)
error <= 1;

state <= NEXT_STATE;

end

end

NEXT_STATE:
begin

if(remaining > current_burst)
remaining <= remaining - current_burst;
else
remaining <= 0;

src_addr <= src_addr + (current_burst * 4);
dst_addr <= dst_addr + (current_burst * 4);

if(remaining > current_burst)
begin

state <= READ_START_STATE;

end

else
begin

state <= DONE_STATE;

end

end

DONE_STATE:
begin

busy <= 0;
done <= 1;

state <= IDLE;

end

default:
begin

state <= IDLE;

end

endcase

end

end

endmodule
