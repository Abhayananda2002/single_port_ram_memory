class mem_scb;
	mem_tx tx;
  bit [WIDTH-1:0] mem[int];
  bit [WIDTH-1:0] actual_output,expected_output;
	function new();
	endfunction
	task run();
		$display("inside scoreboard");
		forever begin
			#10
          mem_common::mon2scb.get(tx);
          //reference logic
          if(tx.wr_rd)
            begin
              mem[tx.addr]=tx.wdata;
            end
          else begin
            //read to the memory
            expected_output=mem[tx.addr];
            actual_output=tx.rdata;
          end
          
          
          //checker logic
          if(expected_output==actual_output)begin
            mem_common::num_matches++;
          end
        else begin
          mem_common::num_mismatches++;
        end
          
			
		end
	endtask
endclass
