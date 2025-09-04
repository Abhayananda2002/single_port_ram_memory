class mem_gen;
  mem_tx tx ,tx_t,txq[$];
  int queue[$];
  int queue1[$];
  bit [3:0] v;
  
  
  
  
	function new();
      for(int i=0;i<16;i++) begin
        v=i;
      //  if(i%2==0)begin
        if(!(v inside {queue}))
         queue.push_back(v);
    end
//         else begin
//           if(!(v inside {queue1}))
//          queue1.push_back(v);
//         end
//       end
  
	endfunction
	task run();
      
    
      
		$display("inside generator");
		case(mem_common::testcase)
			"test_1_wr":begin
				tx=new();
              assert(tx.randomize() with {tx.wr_rd==1;});
				mem_common::gen2bfm.put(tx);
              tx.print("GEN");
			end
          
          
          
//           "test_1_wr_1_rd":begin
//             //write 
//             $display("#########");
//                   repeat(2)begin
// 				    tx=new();
//             assert(tx.randomize() with {tx.wr_rd==1;tx.addr==queue.pop_front();});
//                     mem_common::gen2bfm.put(tx);
//                     tx_t=new tx;
//                     queue.push_back(tx_t.addr);
//                     txq.push_back(tx_t);
//                     tx.print("GEN");
//                 //  end
//             //read        
//         //  repeat(2)begin
//                  tx=new();              
//                   // tx_t=txq.pop_front();
//                     assert(tx.randomize() with {tx.wr_rd==0;tx.wdata==0;tx.addr==queue.pop_front();});
// 			   	 mem_common::gen2bfm.put(tx);
//                  tx.print("GEN");
//             end
//           end
          
          
                      "test_5wr_5rd_same_address":begin //5
 //write 
            $display("#########");
                        repeat(5)begin
				    tx=new();
                    assert(tx.randomize() with {tx.wr_rd==1;});
                    mem_common::gen2bfm.put(tx);
                    tx_t=new tx;
                    txq.push_back(tx_t);
                    tx.print("GEN");
                 end
            //read        
                        repeat(5)begin
                 tx=new();              
                   tx_t=txq.pop_front();
            assert(tx.randomize() with {tx.wr_rd==0;tx.wdata==0;tx.addr==tx_t.addr;});
			   	 mem_common::gen2bfm.put(tx);
                 tx.print("GEN");
            end
          end
          
          
          
             "test_nwr_nrd_diff_address":begin //5
             //write 
            $display("#########");
               repeat(mem_common::count)begin
				    tx=new();
                 assert(tx.randomize() with {tx.wr_rd==1;tx.addr==queue.pop_front();});
                    mem_common::gen2bfm.put(tx);
                    tx_t=new tx;
                    txq.push_back(tx_t);
                 queue.push_back(tx_t.addr);
                    tx.print("GEN");
                 end
            //read        
                    repeat(mem_common::count)begin
                     tx=new();              
                   tx_t=txq.pop_front();
                 //assert(tx.randomize() with {tx.wr_rd==0;tx.wdata==0;tx.addr==tx_t.addr;}); /same address wr_rd 
                 assert(tx.randomize() with {tx.wr_rd==0;tx.wdata==0;tx.addr==queue.pop_front();});
			   	 mem_common::gen2bfm.put(tx);
                 tx.print("GEN");
            end
          end      
  //end
          // "test_consec_wr_rd":begin
//              //write 
//             $display("#########");
//                repeat(mem_common::count)begin
// 				    tx=new();
//                  assert(tx.randomize() with {tx.wr_rd==1;tx.addr==queue.pop_front();});
//                     mem_common::gen2bfm.put(tx);
//                     tx_t=new tx;
//                     txq.push_back(tx_t);
//                  queue.push_back(tx_t.addr);
//                     tx.print("GEN");
//                  end
//             //read        
//                      repeat(mem_common::count)begin
//                 tx=new();              
//                    tx_t=txq.pop_front();
//                        assert(tx.randomize() with {tx.wr_rd==0;tx.wdata==0;tx.addr==queue1.pop_front();});
// 			   	 mem_common::gen2bfm.put(tx);
//                  tx.print("GEN");
//             end
            
            
          
		endcase
	endtask
endclass
