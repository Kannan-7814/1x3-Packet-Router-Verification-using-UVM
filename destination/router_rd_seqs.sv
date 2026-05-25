class router_rbase_seq extends uvm_sequence #(read_xtn);
	
	`uvm_object_utils(router_rbase_seq)

	extern function new(string name="router_rbase_seq");
	
endclass

function router_rbase_seq::new(string name="router_rbase_seq");
	super.new(name);
endfunction 

	
//Correct  Packets Transactions

/*class router_rxtns1 extends router_rbase_seq;

	`uvm_object_utils(router_rxtns1)

	
	extern function new(string name="router_rxtns1");
	extern task body();
endclass

function router_rxtns1::new(string name="router_rxtns1");
	super.new(name);
endfunction

task router_rxtns1::body();
	
		req=read_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize() with {no_of_cycles inside {[1:28]};});
		`uvm_info("ROUTER_RD_SEQUENCE",$sformatf("Printing from the Sequence \n %s",req.sprint()),UVM_HIGH)
		finish_item(req);
		`uvm_info(get_type_name(),"AFTER FINISH ITEM INSIDE SEQUENC",UVM_HIGH)
endtask
*/
 
//Big Packect Transactions

class router_rxtns_big_pkt extends router_rbase_seq;

	`uvm_object_utils(router_rxtns_big_pkt)

	bit [1:0]addr;
	
	extern function new(string name="router_rxtns_big_pkt");
	extern task body();
endclass

function router_rxtns_big_pkt::new(string name="router_rxtns_big_pkt");
	super.new(name);
endfunction

task router_rxtns_big_pkt::body();
	
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"addr",addr))
		`uvm_fatal(get_type_name(),"Getting the Config Failed..!!")
		
		req=read_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize() with {header[7:2] inside {[50:63]} && header[1:0]==addr;});
		`uvm_info("ROUTER_RD_SEQUENCE",$sformatf("Printing from the Sequence \n %s",req.sprint()),UVM_HIGH)
		finish_item(req);
endtask

//medium Packet Transaction

class router_rxtns_medium_pkt extends router_rbase_seq;

	`uvm_object_utils(router_rxtns_medium_pkt)

	bit [1:0]addr;
	
	extern function new(string name="router_rxtns_medium_pkt");
	extern task body();
endclass

function router_rxtns_medium_pkt::new(string name="router_rxtns_medium_pkt");
	super.new(name);
endfunction

task router_rxtns_medium_pkt::body();
	
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"addr",addr))
		`uvm_fatal(get_type_name(),"Getting the Config Failed..!!")
		
		req=read_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize() with {header[7:2] inside {[16:49]} && header[1:0]==addr;});
		`uvm_info("ROUTER_RD_SEQUENCE",$sformatf("Printing from the Sequence \n %s",req.sprint()),UVM_HIGH)
		finish_item(req);
endtask

//Small Packet Transactions

class router_rxtns_small_pkt extends router_rbase_seq;

	`uvm_object_utils(router_rxtns_small_pkt)

	bit [1:0]addr;
	
	extern function new(string name="router_rxtns_small_pkt");
	extern task body();
endclass

function router_rxtns_small_pkt::new(string name="router_rxtns_small_pkt");
	super.new(name);
endfunction

task router_rxtns_small_pkt::body();
	
	if(!uvm_config_db #(bit[1:0])::get(null,get_full_name(),"addr",addr))
		`uvm_fatal(get_type_name(),"Getting the Config Failed..!!")
		
		req=read_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize() with {{header[7:2] inside {[1:15]} && header[1:0]==addr;}});
		`uvm_info("ROUTER_RD_SEQUENCE",$sformatf("Printing from the Sequence \n %s",req.sprint()),UVM_HIGH)
		finish_item(req);
endtask


/*class router_rxtns2 extends router_rbase_seq;

	`uvm_object_utils(router_rxtns2)
	
	extern function new(string name="router_rxtns2");
	extern task body();
endclass

function router_rxtns2::new(string name="router_rxtns2");
	super.new(name);
endfunction

task router_rxtns2::body();
	
		req=read_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize() with {no_of_cycles inside {[30:40]};});
		`uvm_info("ROUTER_RD_SEQUENCE",$sformatf("Printing from the Sequence \n %s",req.sprint()),UVM_HIGH)
		finish_item(req);
		`uvm_info(get_type_name(),"AFTER FINISH ITEM INSIDE SEQUENC",UVM_HIGH)
endtask*/


