class mem_mon;
	mem_tx tx;
 virtual mem_intf vif;
	function new();
   vif=top.pif;
	endfunction
task run();
	$display("inside monitor");
  wait(vif.rst_i==0);
	forever begin
      $display("inside forever loop of monitor");
     @(vif.mon_cb);
      //$display("vif.mon_cb.valid_i==%0d   vif.mon_cb.ready_o=%0d",vif.mon_cb.valid_i,  vif.mon_cb.ready_o);
      if(vif.mon_cb.valid_i==1 &&  vif.mon_cb.ready_o==1 )begin
        tx=new();
        tx.wr_rd =vif.mon_cb.wr_rd_i;
        tx.addr  =vif.mon_cb.addr_i;
        if(vif.mon_cb.wr_rd_i)
        tx.wdata =vif.mon_cb.wdata_i;
        else
        tx.rdata =vif.mon_cb.rdata_o;

        mem_common::mon2cov.put(tx);
        mem_common::mon2scb.put(tx);
        tx.print("MON");
        end
    end
endtask
endclass
