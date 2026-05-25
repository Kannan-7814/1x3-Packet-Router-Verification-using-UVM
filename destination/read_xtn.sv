class read_xtn extends uvm_sequence_item;
	
	`uvm_object_utils(read_xtn)
	rand bit [7:0]header;
	rand bit [7:0]payload_data[];
	bit [7:0]parity;
	rand bit [5:0]no_of_cycles;

	constraint C1{header[1:0]!=3;}
	constraint C2{payload_data.size==header[7:2];}
	constraint C3{header[7:2]!=0;}
	constraint C4{no_of_cycles inside {[1:28]};}

	//UVM METHODS
	extern function new(string name="read_xtn");
	extern function void  do_print(uvm_printer printer);
//	extern function void post_randomize();

endclass: read_xtn

function read_xtn::new(string name="read_xtn");
	super.new(name);
endfunction 

function void read_xtn::do_print(uvm_printer printer);
	 super.do_print(printer);
	printer.print_field("Header",this.header,8,UVM_HEX);
	foreach(payload_data[i]) begin
		printer.print_field($sformatf("Payload_data[%0d]",i),this.payload_data[i],8,UVM_HEX);
		printer.print_field("parity",this.parity,8,UVM_HEX);
		printer.print_field("No_of_cycles",this.no_of_cycles,6,UVM_DEC);
	end
endfunction

/*function void read_xtn::post_randomize();
	parity=0^header;
	foreach(payload_data[i]) begin
		parity=payload_data[i]^parity;
	end
endfunction*/

