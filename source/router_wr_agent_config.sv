class router_wr_agent_config extends uvm_object;

	`uvm_object_utils(router_wr_agent_config)

	virtual router_if vif;
	static int drv_data_cnt=0;
	static int mon_data_cnt=0;

	//UVM ACTIVE
	uvm_active_passive_enum is_active = UVM_ACTIVE;
	
	//UVM METHODS
	extern function new(string name="router_wr_agent_config");


endclass: router_wr_agent_config

function router_wr_agent_config::new(string name="router_wr_agent_config");
	super.new(name);
endfunction
