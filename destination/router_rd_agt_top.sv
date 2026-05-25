class router_rd_agt_top extends uvm_env;
	
	`uvm_component_utils(router_rd_agt_top)
	
	router_rd_agent agnth;
	
//	int no_of_ragent=3;

	extern function new(string name="router_rd_agt_top",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);

endclass

function router_rd_agt_top::new(string name="router_rd_agt_top",uvm_component parent);
	super.new(name,parent);
endfunction

function void router_rd_agt_top::build_phase(uvm_phase phase);
//	agnth=new[no_of_ragent];
//	foreach(agnth[i]) begin
	agnth=router_rd_agent::type_id::create("agnth",this);
	//end	
	super.build_phase(phase);
endfunction 

task router_rd_agt_top::run_phase(uvm_phase phase);
	uvm_top.print_topology;
endtask











	
