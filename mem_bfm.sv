class mem_bfm;
  mem_tx tx;
  virtual	mem_intf vif;
  function new();
    vif=$root.top.pif;
  endfunction
  task run();
    $display("inside bfm driver");
    wait(vif.rst_i==0);
    forever begin
      $display("inside forever loop of bfm");
      mem_common::gen2bfm.get(tx);
      drive_tx(tx);
      tx.print("BFM");
    end
  endtask
  task drive_tx(mem_tx tx); 
    $display("inside the driving task of bfm");
    @(vif.bfm_cb);
    vif.bfm_cb.valid_i<=1;
    vif.bfm_cb.addr_i <= tx.addr;  
    vif.bfm_cb.wr_rd_i<=tx.wr_rd;
    if(tx.wr_rd)
      vif.bfm_cb.wdata_i <=tx.wdata;			         
    wait(vif.bfm_cb.ready_o==1);
    if(!tx.wr_rd)
      tx.rdata =vif.bfm_cb.rdata_o;
    vif.bfm_cb.valid_i <=0;
  endtask
endclass
