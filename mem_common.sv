parameter WIDTH=8;
parameter DEPTH=16;
parameter ADDR_WIDTH=$clog2(DEPTH);
class mem_common;
	static string testcase;
	static mailbox gen2bfm=new();
  	static mailbox mon2scb=new();
	static mailbox mon2cov=new();

	static int count=16;
  static int num_matches;
  static int num_mismatches;
endclass
