class router_vbase_seq extends uvm_sequence #(uvm_sequence_item);

	`uvm_object_utils(router_vbase_seq)
	
	router_wr_sequencer wr_seqrh[];
	router_rd_sequencer rd_seqrh[];

	router_virtual_sequencer vsqrh;
	
	router_wxtns_big_pkt big_pkt_wxtns;
	router_rxtns_big_pkt big_pkt_rxtns;

	router_wxtns_medium_pkt medium_pkt_wxtns;
	router_rxtns_medium_pkt medium_pkt_rxtns;

	router_wxtns_small_pkt small_pkt_wxtns;
	router_rxtns_small_pkt small_pkt_rxtns;
	
	//handle for router_env_config
	router_env_config m_cfg;

	extern function new(string name="router_vbase_seq");
	extern task body();
endclass: router_vbase_seq

function router_vbase_seq::new(string name="router_vbase_seq");
	super.new(name);
endfunction

task router_vbase_seq::body();
	if(!uvm_config_db #(router_env_config)::get(null,get_full_name(),"router_env_config",m_cfg))
	`uvm_fatal("CONFIG","Cannot get() m_cfg from uvm_config_db.Have you set it()")
	
	wr_seqrh=new[m_cfg.no_of_wagent];
	rd_seqrh=new[m_cfg.no_of_ragent];

	assert($cast(vsqrh,m_sequencer)) 
	else 
	begin
		`uvm_error("BODY","Error in $cast of virtual sequencer")
	end
	foreach(wr_seqrh[i])
		wr_seqrh[i]=vsqrh.wr_seqrh[i];
	foreach(rd_seqrh[i])
		rd_seqrh[i]=vsqrh.rd_seqrh[i];
endtask: body		

//Big packet sequence

class router_big_pkt_vseq extends router_vbase_seq;
	
	`uvm_object_utils(router_big_pkt_vseq)
	
	bit [1:0]addr;

	extern function new(string name="router_big_pkt_vseq");
	extern task body();
endclass: router_big_pkt_vseq

function router_big_pkt_vseq::new(string name="router_big_pkt_vseq");
	super.new(name);
endfunction

//task body()

task router_big_pkt_vseq::body();
	super.body();
	if(!uvm_config_db #(bit [1:0])::get(null,get_full_name(),"addr",addr))
	`uvm_fatal(get_type_name(),"Cannot get() m_cfg from uvm_config_db.Have you set it()")
	if(m_cfg.has_wagent) begin
		big_pkt_wxtns=router_wxtns_big_pkt::type_id::create("big_pkt_wxtns");
	end

	if(m_cfg.has_ragent) begin
		big_pkt_rxtns=router_rxtns_big_pkt::type_id::create("big_pkt_rxtns");
	end

	fork
		begin
			big_pkt_wxtns.start(wr_seqrh[0]);
		end

	begin
		if(addr==2'b00)
			big_pkt_rxtns.start(rd_seqrh[0]);
			if(addr==2'b01)
				big_pkt_rxtns.start(rd_seqrh[1]);
			if(addr==2'b10)
				big_pkt_rxtns.start(rd_seqrh[2]);
	end
	join
endtask

//Medium Packet Sequence

class router_medium_pkt_vseq extends router_vbase_seq;
	
	`uvm_object_utils(router_medium_pkt_vseq)
	bit [1:0]addr;
	extern function new(string name="router_medium_pkt_vseq");
	extern task body();
endclass: router_medium_pkt_vseq

function router_medium_pkt_vseq::new(string name="router_medium_pkt_vseq");
	super.new(name);
endfunction

//task body()

task router_medium_pkt_vseq::body();
	super.body();
	
	if(!uvm_config_db #(bit [1:0])::get(null,get_full_name(),"addr",addr))
	`uvm_fatal(get_type_name(),"Cannot get() m_cfg from uvm_config_db.Have you set it()")
	if(m_cfg.has_wagent) begin
	medium_pkt_wxtns=router_wxtns_medium_pkt::type_id::create("medium_pkt_wxtns");
	end
	if(m_cfg.has_ragent) begin
	medium_pkt_rxtns=router_rxtns_medium_pkt::type_id::create("medium_pkt_rxtns");
	end

	fork
		begin
			medium_pkt_wxtns.start(wr_seqrh[0]);
		end

	begin
		if(addr==2'b00)
			medium_pkt_rxtns.start(rd_seqrh[0]);
			if(addr==2'b01)
				medium_pkt_rxtns.start(rd_seqrh[1]);
			if(addr==2'b10)
				medium_pkt_rxtns.start(rd_seqrh[2]);
	end
	join
endtask

//Small Packet Sequence

class router_small_pkt_vseq extends router_vbase_seq;
	
	`uvm_object_utils(router_small_pkt_vseq)
	bit [1:0]addr;
	extern function new(string name="router_small_pkt_vseq");
	extern task body();
endclass: router_small_pkt_vseq

function router_small_pkt_vseq::new(string name="router_small_pkt_vseq");
	super.new(name);
endfunction

//task body()

task router_small_pkt_vseq::body();
	super.body();
	
	if(!uvm_config_db #(bit [1:0])::get(null,get_full_name(),"addr",addr))
	`uvm_fatal(get_type_name(),"Cannot get() m_cfg from uvm_config_db.Have you set it()")
	if(m_cfg.has_wagent) begin
	small_pkt_wxtns=router_wxtns_small_pkt::type_id::create("small_pkt_wxtns");
	end
	if(m_cfg.has_ragent) begin
	small_pkt_rxtns=router_rxtns_small_pkt::type_id::create("small_pkt_rxtns");
	end

	fork
		begin
			small_pkt_wxtns.start(wr_seqrh[0]);
		end

	begin
		if(addr==2'b00)
			small_pkt_rxtns.start(rd_seqrh[0]);
			if(addr==2'b01)
				small_pkt_rxtns.start(rd_seqrh[1]);
			if(addr==2'b10)
				small_pkt_rxtns.start(rd_seqrh[2]);
	end
	join	
endtask










