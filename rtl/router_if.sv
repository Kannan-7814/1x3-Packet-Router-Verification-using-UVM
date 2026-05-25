interface router_if(input bit clock);

	logic [7:0] data_in;
	logic [7:0] data_out;
	logic rst;
	logic error;
	logic busy;
	logic read_enb;
	logic vld_out;
	logic pkt_valid;
	bit clk;
	
//	assign clk=clock;

//	modport DUV_MP (input data_in,clk, rst, read_enb,pkt_valid,
//			output data_out,vld_out,error,busy);

	//Write Driver clocking block
	clocking wdr_cb @(posedge clock);
		default input #1 output #1;
		output data_in;
		output pkt_valid;
		output rst;
		input error;
		input busy;
	endclocking 
	// Read Driver clocking block 
	clocking rdr_cb @(posedge clock);
		default input #1 output #1;
		output read_enb;
		input vld_out;
	endclocking
	//Write Driver MP
	modport WDR_MP (clocking wdr_cb);
	//Read Driver MP
	modport RDR_MP (clocking rdr_cb);
	//Write Monitor clocking block
	clocking wmon_cb @(posedge clock);
		default input #1 output #1;
		input data_in;
		input pkt_valid;
		input error;
		input rst;
		input busy;
	endclocking
	//Read Monitor clocking block 
	clocking rmon_cb @(posedge clock);
		default input #1 output #1;
		input data_out;
		input read_enb;
	endclocking
	//Write Monitor MP
	modport WMON_MP (clocking wmon_cb);
	//Read Monitor MP
	modport RMON_MP (clocking rmon_cb);
endinterface: router_if
