module top;

	import router_test_pkg::*;

	import uvm_pkg::*;

	`include "uvm_macros.svh"

	bit clock;
	always 
		#10 clock=!clock;

	router_if in(clock);
	router_if in0(clock);
	router_if in1(clock);
	router_if in2(clock);	

	//Instantiate the RTL and pass the interface
	
	router_top RTL (.data_in(in.data_in),.resetn(in.rst), .pkt_valid(in.pkt_valid), .err(in.error), .busy(in.busy),
	 .read_enb_0(in0.read_enb), .vld_out_0(in0.vld_out),.data_out_0(in0.data_out),
	 .read_enb_1(in1.read_enb), .vld_out_1(in1.vld_out),.data_out_1(in1.data_out),
 	 .read_enb_2(in2.read_enb), .vld_out_2(in2.vld_out),.data_out_2(in2.data_out));

	initial
		begin
			
			`ifdef VCS
			$fsdbDumpvars(0,top);
			`endif

			uvm_config_db #(virtual router_if)::set(null,"*","vif",in);
			uvm_config_db #(virtual router_if)::set(null,"*","vif_0",in0);
			uvm_config_db #(virtual router_if)::set(null,"*","vif_1",in1);
			uvm_config_db #(virtual router_if)::set(null,"*","vif_2",in2);
			run_test();
		end
endmodule
