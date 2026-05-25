class router_tb extends uvm_env;

	`uvm_component_utils(router_tb)

	router_wr_agt_top wagt_top;
	router_rd_agt_top ragt_top[];
	router_virtual_sequencer v_sequencer;

	router_scoreboard sb;
	
	router_env_config m_cfg;

	extern function new(string name="router_tb", uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);

endclass 

function router_tb::new(string name="router_tb",uvm_component parent);
	super.new(name,parent);
endfunction 

function void router_tb::build_phase(uvm_phase phase);
	
	begin
	if(!uvm_config_db #(router_env_config)::get(this,"","router_env_config",m_cfg))
		`uvm_fatal("CONFIG","Cannot get() m_cfg from uvm_config_db.Have you set it?")
	if(m_cfg.has_wagent) begin
	//	wagt_top=new[m_cfg.has_wagent];
//	foreach(wagt_top[i]) begin		
	uvm_config_db #(router_wr_agent_config)::set(this,"wagt_top*","router_wr_agent_config",m_cfg.m_wr_agent_cfg);
	
	wagt_top=router_wr_agt_top::type_id::create("wagt_top",this);
	
			//end
		end
	end

	begin
	if(m_cfg.has_ragent) begin
	
	ragt_top=new[m_cfg.no_of_ragent];

//		ragt_top=router_rd_agt_top::type_id::create("ragt_top",this);
	foreach(ragt_top[i]) begin
		
		uvm_config_db #(router_rd_agent_config)::set(this,$sformatf("ragt_top[%0d]*",i),"router_rd_agent_config",m_cfg.m_rd_agent_cfg[i]);
	
		ragt_top[i]=router_rd_agt_top::type_id::create($sformatf("ragt_top[%0d]*",i),this);
			end
		end

	end	

	super.build_phase(phase);
	
	if(m_cfg.has_virtual_sequencer) begin
		v_sequencer=router_virtual_sequencer::type_id::create("v_sequencer",this);
	end

	if(m_cfg.has_scoreboard) begin
		sb=router_scoreboard::type_id::create("sb",this);
	end


endfunction

//Connect Phase

function void router_tb::connect_phase(uvm_phase phase);
	if(m_cfg.has_virtual_sequencer) begin
		if(m_cfg.has_wagent) begin
			for(int i=0;i<m_cfg.no_of_wagent;i++) begin
			v_sequencer.wr_seqrh[i]=wagt_top.agnth.seqrh;
			end
		end
	

		if(m_cfg.has_ragent) begin
			for(int i=0;i<m_cfg.no_of_ragent;i++) begin
			v_sequencer.rd_seqrh[i]=ragt_top[i].agnth.seqrh;
			end
		end
	end

	if(m_cfg.has_scoreboard) begin
		if(m_cfg.has_wagent) begin
			for(int i=0;i<m_cfg.no_of_wagent;i++) begin
			wagt_top.agnth.monh.monitor_port.connect(sb.fifo_wrh.analysis_export);
			end
		end
		if(m_cfg.has_ragent) begin	
			for(int i=0;i<m_cfg.no_of_ragent;i++) begin
			ragt_top[i].agnth.monh.monitor_port.connect(sb.fifo_rdh[i].analysis_export);
			end
		end
	end
endfunction






