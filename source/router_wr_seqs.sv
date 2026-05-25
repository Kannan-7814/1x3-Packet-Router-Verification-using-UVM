class router_wr_seq extends uvm_sequence #(write_xtn);

	`uvm_object_utils(router_wr_seq);

	extern function new(string name="router_wr_seq");

endclass

function router_wr_seq::new(string name="router_wr_seq");
	super.new(name);
endfunction

class router_wxtns_small_pkt extends router_wr_seq;

	`uvm_object_utils(router_wxtns_small_pkt)
	
	bit[1:0] addr;

	extern function new(string name="router_wxtns_small_pkt");
	extern task body();

endclass

function router_wxtns_small_pkt::new(string name="router_wxtns_small_pkt");
	super.new(name);
endfunction

task router_wxtns_small_pkt::body();
	begin
		if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"addr",addr))
			`uvm_fatal(get_type_name(),"getting config failed,check if set properly")
		req=write_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize with {header[7:2] inside{[1:15]} && header[1:0]==addr;});
		`uvm_info("ROUTER_WR_SEQUENCE", $sformatf("Printing from sequence \n %s",req.sprint()), UVM_HIGH)
		finish_item(req);
	end
endtask	

//Medium packet sequence

class router_wxtns_medium_pkt extends router_wr_seq;

	`uvm_object_utils(router_wxtns_medium_pkt)

	bit [1:0]addr;

	extern function new(string name="router_wxtns_medium_pkt");
	extern task body();
endclass

function router_wxtns_medium_pkt::new(string name="router_wxtns_medium_pkt");
	super.new(name);
endfunction  

task router_wxtns_medium_pkt::body();
	
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"addr",addr))
		`uvm_fatal(get_type_name(),"getting the configuration failed !!")
		req=write_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize() with {header[7:2] inside {[16:49]} && header[1:0]==addr;});
		`uvm_info("ROUTER_WR_SEQUENCE",$sformatf("Printing from sequence \n %s",req.sprint()),UVM_HIGH)
		finish_item(req);
endtask

//----------------------------------BIG PACKET-------------

class router_wxtns_big_pkt extends router_wr_seq;

	`uvm_object_utils(router_wxtns_big_pkt)

	bit [1:0]addr;
	
	extern function new(string name="router_wxtns_big_pkt");
	extern task body();

endclass

function router_wxtns_big_pkt::new(string name="router_wxtns_big_pkt");
	super.new(name);
endfunction


task router_wxtns_big_pkt::body();

	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"addr",addr))
		`uvm_fatal(get_type_name(),"getting the configuration failed !!")
		req=write_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize() with {header[7:2] inside {[50:63]} && header[1:0]==addr;});
		`uvm_info("ROUTER_WR_SEQUENCE",$sformatf("Printing from sequence \n %s",req.sprint()),UVM_HIGH)
		finish_item(req);
endtask


