module memory_assert (clk_i,rst_i,valid_i,ready_o,wr_rd_i,addr_i,wdata_i,rdata_o);
  parameter WIDTH=8;
  parameter DEPTH=16;
  parameter ADDR_WIDTH=$clog2(DEPTH);
  //this will help us that how many bits we need to take for address
  //declaration and direction
  input wire clk_i,rst_i;
  input wire valid_i;
  input wire wr_rd_i;
  input wire [ADDR_WIDTH-1:0]addr_i;
  input wire [WIDTH-1:0]wdata_i;
  input wire ready_o;
  input wire [WIDTH-1:0]rdata_o;
  reg [WIDTH-1:0]mem[DEPTH-1:0];
 property handshake;
   @(posedge clk_i) valid_i==1 |-> ready_o==1;
 endproperty
  HANDSHAKE:assert property(handshake);
  property wr_rd;
    
    @(posedge clk_i) valid_i==1 && ready_o==1  |-> ##1  wr_rd_i==1 || wr_rd_i==0;
    
  endproperty
  WR_RD:assert property(wr_rd);
   property addr;
    
     @(posedge clk_i) wr_rd_i==1  |-> !($isunknown(addr_i));
    
  endproperty
 ADDR:assert property(addr);
  
  property wdata;
    
    @(posedge clk_i) wr_rd_i==1  |-> !($isunknown(wdata_i));

    endproperty
    WDATA:assert property(wdata);
    property rdata;
      @(posedge clk_i) wr_rd_i==1  |-> !($isunknown(rdata_o));

    endproperty
    RDATA:assert property(rdata);
    
  
  
  
endmodule
