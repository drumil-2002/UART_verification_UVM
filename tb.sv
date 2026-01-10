`include "uvm_macros.svh"
import uvm_pkg::*;



/////configuration of environment///
class uart_config extends uvm_object;
    `uvm_object_utils(uart_config)
    
    function new(input string path = "uart_config");
        super.new(path);
    endfunction
    
    uvm_active_passive_enum agent_type = UVM_ACTIVE;
endclass



/////operation types////
typedef enum bit[3:0] {
    rand_baud_1_stop = 0,       ///rand baud with single stop
    rand_length_1_stop = 1,     ///rand length with single stop
    length5wp = 2,              ///length 5 with parity
    length6wp = 3,
    length7wp = 4,
    length8wp = 5,
    length5wop = 6,             ///legnth 5 without parity
    length6wop = 7,
    length7wop = 8,
    length8wop = 9,   
    rand_baud_2_stop = 10,
    rand_length_2_stop = 11 
} oper_mode;



////transaction class///
class transaction extends uvm_sequence_item;
    `uvm_object_utils(transaction)
    
    
    rand logic [7:0] tx_data;
    rand logic [16:0] baud;
    rand logic [3:0] length;
    rand logic parity_type;
    rand logic parity_en;
    
    oper_mode op;
    logic tx_start;
    logic rx_start;
    logic rst;
    logic stop2;
    logic tx_done;
    logic rx_done;
    logic tx_err;
    logic rx_err;
    logic[7:0] rx_out;
    
    constraint baud_c {baud inside {4800, 9600, 14400, 19200, 38400, 57600 };}
    constraint length_c {length inside {5,6,7,8};}
    
    function new(input string path = "transaction");
        super.new(path);
    endfunction
endclass



///sequences///

///rand_baud_1_stop
///random baud, fixed length = 8, parity enabled, parity type = random, one stop
class rand_baud extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud)
    
    transaction tr;
    
    function new(input string path = "rand_baud");
        super.new(path);
    endfunction
    
    virtual task body();
        repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = rand_baud_1_stop;
                    tr.length = 8;
                    tr.rst = 1'b0;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b1;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///rand_baud_2_stop
///random baud, fixed length = 8, parity enabled, parity type = random, two stop
class rand_baud_with_2_stop extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_with_2_stop)
    
    transaction tr;
    
    function new(input string path = "rand_baud_with_2_stop");
        super.new(path);
    endfunction
    
    virtual task body();
        repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = rand_baud_2_stop;
                    tr.length = 8;
                    tr.rst = 1'b0;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b1;
                    tr.stop2 = 1'b1;
                finish_item(tr);
            end
    endtask
endclass

///length5wp
///fixed length = 5, random baud, parity enabled
class rand_baud_length_5 extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_5)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_5");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length5wp;
                    tr.rst = 1'b0;
                    tr.tx_data = {3'b000, tr.tx_data[7:3]};
                    tr.length = 5;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b1;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///length6wp
///fixed length = 6, random baud, parity enabled
class rand_baud_length_6 extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_6)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_6");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length6wp;
                    tr.rst = 1'b0;
                    tr.tx_data = {2'b00, tr.tx_data[7:2]};
                    tr.length = 6;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b1;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///length7wp
///fixed length = 7, random baud, parity enabled
class rand_baud_length_7 extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_7)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_7");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length7wp;
                    tr.rst = 1'b0;
                    tr.tx_data = {1'b0, tr.tx_data[7:1]};
                    tr.length = 7;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b1;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///length8wp
///fixed length = 8, random baud, parity enabled
class rand_baud_length_8 extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_8)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_8");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length8wp;
                    tr.rst = 1'b0;
                    tr.tx_data = tr.tx_data[7:0];                    tr.length = 8;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b1;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///length5wop
///fixed length = 5, random baud, parity disabled
class rand_baud_length_5_no_parity extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_5_no_parity)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_5_no_parity");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length5wop;
                    tr.rst = 1'b0;
                    tr.tx_data = {3'b000, tr.tx_data[7:3]};
                    tr.length = 5;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b0;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///length6wop
///fixed length = 6, random baud, parity disabled
class rand_baud_length_6_no_parity extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_6_no_parity)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_6_no_parity");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length6wop;
                    tr.rst = 1'b0;
                    tr.tx_data = {2'b00, tr.tx_data[7:2]};
                    tr.length = 6;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b0;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///length5wop
///fixed length = 7, random baud, parity disabled
class rand_baud_length_7_no_parity extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_7_no_parity)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_7_no_parity");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length7wop;
                    tr.rst = 1'b0;
                    tr.tx_data = {1'b0, tr.tx_data[7:1]};
                    tr.length = 7;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b0;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

///length8wop
///fixed length = 8, random baud, parity disabled
class rand_baud_length_8_no_parity extends uvm_sequence #(transaction);
    `uvm_object_utils(rand_baud_length_8_no_parity)
    
    transaction tr;
    
    function new(input string path = "rand_baud_length_8_no_parity");
        super.new(path);
    endfunction
    
    virtual task body();
      repeat(5)
            begin
                tr = transaction :: type_id :: create("tr");
                start_item(tr);
                    assert(tr.randomize());
                    tr.op = length8wop;
                    tr.rst = 1'b0;
                    tr.tx_data = tr.tx_data[7:0];
                    tr.length = 8;
                    tr.tx_start = 1'b1;
                    tr.rx_start = 1'b1;
                    tr.parity_en = 1'b0;
                    tr.stop2 = 1'b0;
                finish_item(tr);
            end
    endtask
endclass

//inject error
class parity_error_seq extends uvm_sequence #(transaction);
  `uvm_object_utils(parity_error_seq)
  
    function new(input string path = "parity_error_seq");
        super.new(path);
    endfunction

  transaction tr;

  task body();
    tr = transaction::type_id::create("tr");
    start_item(tr);
      assert(tr.randomize());
      tr.parity_en   = 1;
      tr.parity_type = 1;      // expect odd
      tr.tx_data[0]  = ~tr.tx_data[0]; // force mismatch
      tr.stop2       = 0;
      tr.tx_start    = 1;
      tr.rx_start    = 1;
    finish_item(tr);
  endtask
endclass


/////driver////
class driver extends uvm_driver #(transaction);
    `uvm_component_utils(driver)
    
    transaction tr;
    virtual uart_if vif;
    
    function new(input string path = "driver", uvm_component parent = null);
        super.new(path, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        tr = transaction :: type_id :: create("tr");
        if(!uvm_config_db #(virtual uart_if) :: get(this, "", "vif", vif))
            `uvm_error("DRV","Unable to access interface");
    endfunction
    
    task reset_dut();
        repeat(5)
            begin
                vif.rst <= 1'b1;
                vif.tx_start <= 1'b0;
                vif.rx_start <= 1'b0;
                vif.tx_data <= 8'h00;
                vif.baud <= 16'h0;
                vif.length <= 4'h0;
                vif.parity_type <= 1'b0;
                vif.parity_en <= 1'b0;
                vif.stop2 <= 1'b0;
                `uvm_info("DRV", "System reset: start of simulation", UVM_MEDIUM);
                @(posedge vif.clk);
            end
    endtask
    
    task drive();
        reset_dut();
        
        forever begin
            seq_item_port.get_next_item(tr);
                vif.rst <= 1'b0;
                vif.tx_start <= tr.tx_start;
                vif.rx_start <= tr.rx_start;
                vif.tx_data <= tr.tx_data;
                vif.baud <= tr.baud;
                vif.length <= tr.length;
                vif.parity_type <= tr.parity_type;
                vif.parity_en <= tr.parity_en;
                vif.stop2 <= tr.stop2;
                
                `uvm_info("DRV", $sformatf("baud:%0d | length=%0d | parity=%0d | parity_en=%0d | tx_data=%0d | stop2=%0d", tr.baud, tr.length, tr.parity_type, tr.parity_en, tr.tx_data, tr.stop2), UVM_NONE)
                
                @(posedge vif.clk);
                @(posedge vif.tx_done);
                @(negedge vif.rx_done);
            seq_item_port.item_done();
        end
    endtask
    
    virtual task run_phase(uvm_phase phase);
        drive();
    endtask
endclass



////monitor/////
class monitor extends uvm_monitor;
    `uvm_component_utils(monitor)
    
    transaction tr;
    virtual uart_if vif;
    uvm_analysis_port#(transaction) send;
    
    covergroup uart_cg;

    option.per_instance = 1;

    // Configuration coverage

    cp_baud : coverpoint tr.baud {
      bins b4800  = {4800};
      bins b9600  = {9600};
      bins b14400 = {14400};
      bins b19200 = {19200};
      bins b38400 = {38400};
      bins b57600 = {57600};
    }

    cp_length : coverpoint tr.length {
      bins l5 = {5};
      bins l6 = {6};
      bins l7 = {7};
      bins l8 = {8};
    }

    cp_parity_en : coverpoint tr.parity_en {
      bins off = {0};
      bins on  = {1};
    }

    cp_parity_type : coverpoint tr.parity_type {
      bins even = {0};
      bins odd  = {1};
    }

    cp_stop : coverpoint tr.stop2 {
      bins one = {0};
      bins two = {1};
    }

    // Result coverage

    cp_tx_done : coverpoint tr.tx_done {
      bins done = {1};
    }

    cp_rx_done : coverpoint tr.rx_done {
      bins done = {1};
    }

    // Cross coverage

    // All valid UART configurations
    x_cfg :
      cross cp_length, cp_parity_en, cp_parity_type, cp_stop {
        ignore_bins no_parity_type =
          binsof(cp_parity_en.off) && binsof(cp_parity_type);
      }

    // Baud vs frame format
    x_baud_cfg :
      cross cp_baud, cp_length, cp_stop;


  endgroup
  	
  
  
  
  

  
  function new(input string path = "monitor", uvm_component parent = null);
        super.new(path, parent);
    	uart_cg = new();
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        tr = transaction :: type_id :: create("tr");
        send = new("send", this);
        if(!uvm_config_db #(virtual uart_if) :: get(this, "", "vif", vif))
            `uvm_error("MON","Unable to access interface");
    endfunction
    
    virtual task run_phase(uvm_phase phase);
        forever begin
            @(posedge vif.clk);
            
            if(vif.rst)
                begin
                    tr.rst = 1'b1;
                    `uvm_info("MON", "System reset detected", UVM_NONE)
                    send.write(tr);
                end
                
            else
                begin
                    @(posedge vif.tx_done);
                        tr.rst = 1'b0;
                        tr.tx_start = vif.tx_start;
                        tr.rx_start = vif.rx_start;
                        tr.tx_data = vif.tx_data;
                        tr.baud = vif.baud;
                        tr.length = vif.length;
                        tr.parity_type = vif.parity_type;
                        tr.parity_en = vif.parity_en;
                        tr.stop2 = vif.stop2;  
                  @(posedge vif.rx_done);
                  		if (tr.parity_en)
  							tr.rx_err = 1'b1;
                        tr.rx_out = vif.rx_out;
                        tr.rx_err = vif.rx_err;
                        tr.tx_done = 1'b1;
                        tr.rx_done = vif.rx_done;          		
                        
                    `uvm_info("MON", $sformatf("baud:%0d | length=%0d | parity=%0d | parity_en=%0d | tx_data=%0d | rx_out=%0d", tr.baud, tr.length, tr.parity_type, tr.parity_en, tr.tx_data, tr.rx_out), UVM_NONE)
                  
                     uart_cg.sample();
                     send.write(tr);                  
                end
        end
    endtask
    
endclass



/////scoreboard//////
class scoreboard extends uvm_scoreboard;
    `uvm_component_utils(scoreboard)
    
    uvm_analysis_imp#(transaction, scoreboard) recv;
    
    function new(input string path = "scoreboard", uvm_component parent = null);
        super.new(path, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        recv = new("recv", this);
    endfunction
    
    virtual function void write(transaction tr);
        `uvm_info("SCO", $sformatf("baud:%0d | length=%0d | parity=%0d | parity_en=%0d | tx_data=%0d | rx_out=%0d", tr.baud, tr.length, tr.parity_type, tr.parity_en, tr.tx_data, tr.rx_out), UVM_NONE)
        if(tr.rst == 1'b1)
            `uvm_info("SC0", "System reset", UVM_NONE)
        else if(tr.tx_data == tr.rx_out)
            `uvm_info("SC0", "TEST PASSED", UVM_NONE)
        else
            `uvm_info("SC0", "TEST FAILED", UVM_NONE)
            
        $display("-----------------------------------------");
    endfunction
endclass


////agent/////
class agent extends uvm_agent;
    `uvm_component_utils(agent)
    
    uart_config cfg;
    driver d;
    uvm_sequencer#(transaction) seqr;
    monitor m;
    
    function new(input string path = "agent", uvm_component parent = null);
        super.new(path, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        cfg = uart_config :: type_id :: create("cfg");
        m = monitor :: type_id :: create("m", this);
        
        if(cfg.agent_type == UVM_ACTIVE)
            begin
                d = driver :: type_id :: create("d",this);
                seqr = uvm_sequencer#(transaction) :: type_id :: create("seqr", this);
            end  
    endfunction
    
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if(cfg.agent_type == UVM_ACTIVE)
            begin
                d.seq_item_port.connect(seqr.seq_item_export);
            end
    endfunction
endclass



/////environment////
class env extends uvm_env;
    `uvm_component_utils(env)
    
    agent a;
    scoreboard s;
    
    function new(input string path = "env", uvm_component parent = null);
        super.new(path, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        a = agent :: type_id :: create("a", this);
        s = scoreboard :: type_id :: create("s", this);
    endfunction
    
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        a.m.send.connect(s.recv);
    endfunction
endclass



/////test/////
class test extends uvm_test;
    `uvm_component_utils(test)
    
     function new(input string path = "test", uvm_component parent = null);
        super.new(path, parent);
    endfunction  
    
     env e;
     rand_baud rb;
     rand_baud_with_2_stop rb2;
     
     rand_baud_length_5 rbl5;
     rand_baud_length_6 rbl6;
     rand_baud_length_7 rbl7;
     rand_baud_length_8 rbl8;
     
     rand_baud_length_5_no_parity rbl5np;
     rand_baud_length_6_no_parity rbl6np;
     rand_baud_length_7_no_parity rbl7np;
     rand_baud_length_8_no_parity rbl8np;
  
  	 parity_error_seq pes;
     
     virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        e = env::type_id::create("e", this);
        rb = rand_baud :: type_id :: create("rb");
        rb2 = rand_baud_with_2_stop :: type_id :: create("rb2");
        
        rbl5 = rand_baud_length_5 :: type_id :: create("rbl5");
        rbl6 = rand_baud_length_6 :: type_id :: create("rbl6");
        rbl7 = rand_baud_length_7 :: type_id :: create("rbl7");
        rbl8 = rand_baud_length_8 :: type_id :: create("rbl8");
        
        rbl5np = rand_baud_length_5_no_parity :: type_id :: create("rbl5np");
        rbl6np = rand_baud_length_6_no_parity :: type_id :: create("rbl6np");
        rbl7np = rand_baud_length_7_no_parity :: type_id :: create("rbl7np");
        rbl8np = rand_baud_length_8_no_parity :: type_id :: create("rbl8np");
       
       	pes = parity_error_seq::type_id::create("pes");
     endfunction
     
     virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this);
       
        rb.start(e.a.seqr);

        rb2.start(e.a.seqr);
       	
       
        rbl5.start(e.a.seqr);

        rbl6.start(e.a.seqr);

        rbl7.start(e.a.seqr);

       	rbl8.start(e.a.seqr);

       
       	rbl5np.start(e.a.seqr);

      	rbl6np.start(e.a.seqr);

      	rbl7np.start(e.a.seqr);

        rbl8np.start(e.a.seqr);

 
        phase.drop_objection(this);
     endtask
endclass



////top/////
module tb;
  uart_if vif();

  uart_top dut (.clk(vif.clk), .rst(vif.rst), .tx_start(vif.tx_start), .rx_start(vif.rx_start), .tx_data(vif.tx_data), .baud(vif.baud), .length(vif.length), .parity_type(vif.parity_type), .parity_en(vif.parity_en),.stop2(vif.stop2),.tx_done(vif.tx_done), .rx_done(vif.rx_done), .tx_err(vif.tx_err), .rx_err(vif.rx_err), .rx_out(vif.rx_out));
  
  initial begin
    vif.clk <= 0;
  end

  always #5 vif.clk <= ~vif.clk;

  initial begin
    uvm_config_db#(virtual uart_if)::set(null, "*", "vif", vif);
    run_test("test");
   end
 
endmodule
