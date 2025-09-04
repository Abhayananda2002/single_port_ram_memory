module top;
reg clk,rst;
mem_env env;
  mem_intf pif(.clk_i(clk),.rst_i(rst));

  memory #(.WIDTH(WIDTH),.ADDR_WIDTH(ADDR_WIDTH)) dut(                                                                               
                                                                                             .clk_i 		(pif.clk_i),
	                                                                                         .rst_i   	    (pif.rst_i),
												  											 .valid_i		(pif.valid_i),
																							 .ready_o		(pif.ready_o),
																							 .wr_rd_i		(pif.wr_rd_i),
																							 .wdata_i		(pif.wdata_i),
                                                                                             .rdata_o		(pif.rdata_o),
                                                                                              .addr_i       (pif.addr_i));
  
  
  memory_assert #(.WIDTH(WIDTH),.ADDR_WIDTH(ADDR_WIDTH)) dut_assert(                                                                               
                                                                                             .clk_i 		(pif.clk_i),
	                                                                                         .rst_i   	    (pif.rst_i),
												  											 .valid_i		(pif.valid_i),
																							 .ready_o		(pif.ready_o),
																							 .wr_rd_i		(pif.wr_rd_i),
																							 .wdata_i		(pif.wdata_i),
                                                                                             .rdata_o		(pif.rdata_o),
                                                                                              .addr_i       (pif.addr_i));
  
  
  
  always #5 clk=~clk;
initial begin
	if($value$plusargs("testcase=%0s",mem_common::testcase))begin
		$display("testcase=%0s",mem_common::testcase);
    end
		else
			$display("testcase is not fetched");
end
initial begin
	clk=0;
	rst=1;
	@(posedge clk);
	rst=0;
end
  initial begin
	env=new();
    $display("memory for environment got created and entered into agent");
	env.run();
end

initial begin
	$dumpfile("dump.vcd");
	$dumpvars();
	#1500;
    $display("coveraage percentage=%f",$get_coverage());
  if(mem_common::num_matches!=mem_common::count && mem_common::num_mismatches!=0)begin
    $display("###test failed### num_matches=%0d num_mismatches=%0d",mem_common::num_matches,mem_common::num_mismatches);
    
  end
  else begin
    $display("###test passed### num_matches=%0d num_mismatches=%0d",mem_common::num_matches,mem_common::num_mismatches);
  end
 #10;
  rst=1;
  #1; rst=0;
  
  
 #1; $finish();
end
endmodule
