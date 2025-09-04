class mem_env;
	mem_agent agent;
	mem_scb scb;
  function new();
            agent=new();
			scb=new();
	endfunction
	task run();
		$display("inside environment");
		fork
          agent.run();
          scb.run();
		join
	endtask

endclass
