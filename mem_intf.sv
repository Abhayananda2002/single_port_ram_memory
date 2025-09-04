interface mem_intf(input clk_i,rst_i);
    bit [ADDR_WIDTH-1:0]addr_i;
	bit [WIDTH-1:0]wdata_i;
	bit [WIDTH-1:0]rdata_o;
	bit valid_i;
    bit ready_o;
    bit wr_rd_i;
  
  
  clocking bfm_cb @( posedge clk_i);
    default input #0 output #1;
    input rdata_o;
    input  ready_o;
    output #1 valid_i;
    output wr_rd_i;
    output wdata_i;
    output addr_i;
  endclocking
  clocking mon_cb @( posedge clk_i);
    default input #0;
    input rdata_o;
    input  ready_o;
   input valid_i;
   input wr_rd_i;
   input wdata_i;
   input addr_i;
  endclocking
  
endinterface
