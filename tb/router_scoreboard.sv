class router_scoreboard extends uvm_scoreboard;

	`uvm_component_utils(router_scoreboard)

	uvm_tlm_analysis_fifo #(read_xtn) fifo_rdh[];
	uvm_tlm_analysis_fifo #(write_xtn) fifo_wrh;

	write_xtn wr_data,write_cov_data;
	read_xtn rd_data,read_cov_data;
	router_env_config m_cfg;

	int data_verified_cnt;
	
	extern function new(string name="router_scoreboard",uvm_component parent);
	//extern function void pkt_write(write_xtn wd);
	extern function void build_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern function void check_data(read_xtn rd);
	extern function void report_phase(uvm_phase phase);

covergroup router_fcov1;
	option.per_instance=1;
	CHANNEL: coverpoint write_cov_data.header [1:0]{
					bins low={2'b00};
					bins mid1={2'b01};
					bins mid2={2'b10};
					}
	PAYLOAD_SIZE: coverpoint write_cov_data.header [7:2] {
					bins small_packet={[1:15]};
					bins medium_packet={[16:49]};
					bins big_packet={[50:63]};
					}
	BAD_PKT: coverpoint write_cov_data.err{ bins bad_pkt={1};}
	CHANNEL_X_PAYLOAD_SIZE:cross CHANNEL,PAYLOAD_SIZE;
	CHANNEL_X_PAYLOAD_SIZE_X_BAD_PKT:cross CHANNEL,PAYLOAD_SIZE,BAD_PKT;
endgroup

covergroup router_fcov2;
	option.per_instance=1;
	CHANNEL: coverpoint read_cov_data.header [1:0]{
					bins low={2'b00};
					bins mid1={2'b01};
					bins mid2={2'b10};
					}
	PAYLOAD_SIZE: coverpoint read_cov_data.header [7:2] {
					bins small_packet={[1:15]};
					bins medium_packet={[16:49]};
					bins big_packet={[50:63]};
					}
	CHANNEL_X_PAYLOAD_SIZE:cross CHANNEL,PAYLOAD_SIZE;
endgroup

endclass

function router_scoreboard::new(string name="router_scoreboard", uvm_component parent);
	super.new(name,parent);
	router_fcov1=new();
	router_fcov2=new();
endfunction

function void router_scoreboard::build_phase(uvm_phase phase);

	super.build_phase(phase);
	
	if(!uvm_config_db #(router_env_config)::get(this,"","router_env_config",m_cfg))
		`uvm_fatal("ENV_CONFIG","NO UPDATE")
		
		fifo_wrh=new("fifo_wrh",this);
		fifo_rdh=new[m_cfg.no_of_ragent];	
		foreach(fifo_rdh[i]) begin
			fifo_rdh[i]=new($sformatf("fifo_rdh[%0d]*",i),this);
		end
endfunction


task router_scoreboard::run_phase(uvm_phase phase);
	fork
	begin
		forever
			 begin
				wr_data=new();
				fifo_wrh.get(wr_data);
				`uvm_info("WRITE_SB","Write Data", UVM_LOW)
				wr_data.print();
				write_cov_data=wr_data;
				router_fcov1.sample();
			end
	end 
	begin
		forever
		begin
			fork
		begin
			begin
				rd_data=new();		
				fifo_rdh[0].get(rd_data);
				`uvm_info(get_type_name(),"Read Data from fifo_rdh[0]",UVM_LOW)
				rd_data.print();
				check_data(rd_data);
				read_cov_data=rd_data;
				router_fcov2.sample();
			end
			begin
				rd_data=new();		
				fifo_rdh[1].get(rd_data);
				`uvm_info(get_type_name(),"Read Data from fifo_rdh[1]",UVM_LOW)
				rd_data.print();
				check_data(rd_data);
				read_cov_data=rd_data;
				router_fcov2.sample();
			end
			begin
				rd_data=new();		
				fifo_rdh[2].get(rd_data);
				`uvm_info(get_type_name(),"Read Data from fifo_rdh[2]",UVM_LOW)
				rd_data.print();
				check_data(rd_data);
				read_cov_data=rd_data;
				router_fcov2.sample();
			end
		end
	join_any
	disable fork;
	end
end
join

endtask

function void router_scoreboard::check_data(read_xtn rd);
	if(wr_data.header==rd_data.header)
		`uvm_info("SB","Header Matched Successfully",UVM_MEDIUM)
	else 
		`uvm_error("SB","Header Mismatch")

	if(wr_data.payload_data==rd_data.payload_data)
		`uvm_info("SB","PAYLOAD Matched Successfully",UVM_MEDIUM)
	else 
		`uvm_error("SB","PAYLOAD Mismatch")

	if(wr_data.parity==rd_data.parity)
		`uvm_info("SB","PARITY Matched Successfully",UVM_MEDIUM)
	else 
		`uvm_error("SB","PARITY Mismatch")
	data_verified_cnt++;

endfunction

function void router_scoreboard::report_phase(uvm_phase phase);
	`uvm_info(get_type_name(),$sformatf("REPORT: Number of data verified in SB: %0d",data_verified_cnt),UVM_LOW)
endfunction
