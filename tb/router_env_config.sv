class router_env_config extends uvm_object;

	bit has_wagent=1;
	bit has_ragent=1;
	int no_of_wagent=1;
	int no_of_ragent=3;
	bit has_virtual_sequencer=1;
	bit has_scoreboard=1;
	
	router_wr_agent_config m_wr_agent_cfg;
	router_rd_agent_config m_rd_agent_cfg[];

	`uvm_object_utils(router_env_config)
	
	//Standard UVM Methods:
	extern function new(string name="router_env_config");

endclass: router_env_config

//function constructor

function router_env_config::new(string name="router_env_config");
	super.new(name);
endfunction


