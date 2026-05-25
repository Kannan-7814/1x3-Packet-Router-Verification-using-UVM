class router_base_test extends uvm_test;

	`uvm_component_utils(router_base_test)

	router_tb router_envh;
	router_env_config m_tb_cfg;

	router_wr_agent_config m_wr_cfg;
	router_rd_agent_config m_rd_cfg[];

	int has_ragent=1;
	int has_wagent=1;

	extern function new(string name="router_base_test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void config_router();
endclass
	
function router_base_test::new(string name="router_base_test",uvm_component parent);
	super.new(name,parent);
endfunction 

function void router_base_test::config_router();
	if(has_wagent) begin
	
	 	m_wr_cfg=router_wr_agent_config::type_id::create("m_wr_cfg");
		
		if(!uvm_config_db #(virtual router_if)::get(this,"","vif",m_wr_cfg.vif))
		`uvm_fatal("VIF_CONFIG - WRITE","Cannot get() interface vif from the uvm_config_db.Have you set it?")
		m_wr_cfg.is_active=UVM_ACTIVE;

		m_tb_cfg.m_wr_agent_cfg=m_wr_cfg;
	end

	if(has_ragent) begin
	
//		m_rd_cfg=router_rd_agent_config::type_id::create("m_rd_cfg");
		
		m_rd_cfg=new[m_tb_cfg.no_of_ragent];
			
		foreach(m_rd_cfg[i]) begin
		m_rd_cfg[i]=router_rd_agent_config::type_id::create($sformatf("m_rd_cfg[%0d]",i));
		
		if(!uvm_config_db #(virtual router_if)::get(this,"",$sformatf("vif_%0d",i),m_rd_cfg[i].vif))
			`uvm_fatal("VIF_CONFIG - READ","Cannot get() the interface vif from the uvm_config_db.Have you set it?")
		
//		m_rd_cfg[i]=router_rd_agent_config::type_id::create($sformatf("m_rd_cfg[%0d]",i));
		m_rd_cfg[i].is_active=UVM_ACTIVE;
	
		m_tb_cfg.m_rd_agent_cfg[i]=m_rd_cfg[i];
		end
	
	end

	m_tb_cfg.has_wagent=has_wagent;
	m_tb_cfg.has_ragent=has_ragent;

endfunction: config_router


//---------------Build phase-------------

function void router_base_test::build_phase(uvm_phase phase);
	m_tb_cfg=router_env_config::type_id::create("m_tb_cfg");
	if(has_ragent)
		m_tb_cfg.m_rd_agent_cfg=new[m_tb_cfg.no_of_ragent];
		
	config_router();
	
	uvm_config_db #(router_env_config)::set(this,"*","router_env_config",m_tb_cfg);
	
	super.build_phase(phase);
	
	router_envh=router_tb::type_id::create("router_envh",this);
endfunction

//Router Big Packet Test

class router_big_pkt_test extends router_base_test;

	`uvm_component_utils(router_big_pkt_test)

	router_big_pkt_vseq router_seqh;

	bit[1:0]addr;

	extern function new(string name="router_big_pkt_test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function router_big_pkt_test::new(string name="router_big_pkt_test",uvm_component parent);
	super.new(name,parent);
endfunction 

function void router_big_pkt_test::build_phase(uvm_phase phase);
	super.build_phase(phase);
endfunction 

task router_big_pkt_test::run_phase(uvm_phase phase);
	begin
//	addr=2;	
	uvm_config_db #(bit[1:0])::set(this,"*","addr",addr);
	phase.raise_objection(this);
	router_seqh=router_big_pkt_vseq::type_id::create("router_seqh");
	router_seqh.start(router_envh.v_sequencer);
	phase.drop_objection(this);

	end
endtask

//Medium Packet test

class router_medium_pkt_test extends router_base_test;

	`uvm_component_utils(router_medium_pkt_test)

	router_medium_pkt_vseq router_seqh;
	
	bit[1:0]addr;
	
	extern function new(string name="router_medium_pkt_test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function router_medium_pkt_test::new(string name="router_medium_pkt_test",uvm_component parent);
	super.new(name,parent);
endfunction 

function void router_medium_pkt_test::build_phase(uvm_phase phase);
	super.build_phase(phase);
endfunction 

task router_medium_pkt_test::run_phase(uvm_phase phase);
	begin
//	addr=2;	
	uvm_config_db #(bit[1:0])::set(this,"*","addr",addr);
	phase.raise_objection(this);
	router_seqh=router_medium_pkt_vseq::type_id::create("router_seqh");
	router_seqh.start(router_envh.v_sequencer);
	phase.drop_objection(this);
	end
	
endtask

//Small Packet Test

class router_small_pkt_test extends router_base_test;

	`uvm_component_utils(router_small_pkt_test)

	router_small_pkt_vseq router_seqh;
	
	bit[1:0]addr;

	extern function new(string name="router_small_pkt_test",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
endclass

function router_small_pkt_test::new(string name="router_small_pkt_test",uvm_component parent);
	super.new(name,parent);
endfunction 

function void router_small_pkt_test::build_phase(uvm_phase phase);
	super.build_phase(phase);
endfunction 

task router_small_pkt_test::run_phase(uvm_phase phase);
	begin
//	addr=2;
	uvm_config_db #(bit[1:0])::set(this,"*","addr",addr);
	phase.raise_objection(this);
	router_seqh=router_small_pkt_vseq::type_id::create("router_seqh");
	router_seqh.start(router_envh.v_sequencer);
	phase.drop_objection(this);
	end
endtask




