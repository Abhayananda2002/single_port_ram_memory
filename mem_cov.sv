class mem_cov;
	mem_tx tx;
          bit wr_rd;
	      bit [ADDR_WIDTH-1:0]addr;
	      bit [WIDTH-1:0]wdata;
	      bit [WIDTH-1:0]rdata;
  covergroup cg;
			coverpoint wr_rd
			{
                bins WRITE={1'b1};
				bins READ={1'b0};
            }

	coverpoint addr
		{
          bins addr1={4'b0000};
          bins addr2={4'b0001};
          bins addr3={4'b0010};
          bins addr4={4'b0011};
          bins addr5={4'b0100};
          bins addr6={4'b0101};
          bins addr7={4'b0110};
          bins addr8={4'b0111};
          bins addr9={4'b1000};
          bins addr10={4'b1001};
          bins addr11={4'b1010};
          bins addr12={4'b1011};
          bins addr13={4'b1100};
          bins addr14={4'b1101};
          bins addr15={4'b1110};
          bins addr16={4'b1111};
        }
    
     cross wr_rd,addr;
   
  endgroup

	function new();
      cg=new;
      tx=new();
	endfunction
task run();
	$display("inside coverage");
	forever begin
		#10;
      mem_common::mon2cov.get(tx);
      wr_rd=tx.wr_rd;
      addr=tx.addr;
      wdata=tx.wdata;
      rdata=tx.rdata;
      cg.sample();
	end

endtask
  
endclass