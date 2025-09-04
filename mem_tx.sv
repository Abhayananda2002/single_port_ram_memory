class mem_tx;
	rand bit wr_rd;
	randc bit [ADDR_WIDTH-1:0]addr;
	rand bit [WIDTH-1:0]wdata;
	 bit [WIDTH-1:0]rdata;

	function void print (string name);
      $display("\n*********%s*********",name);
      $display("transaction type=%0s",wr_rd?"WRITE":"READ");
	  $display("addr=%0h",addr);
      $display("wdata=%0h",wdata);
      $display("rdata=%0h",rdata);
endfunction
endclass
