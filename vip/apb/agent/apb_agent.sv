class apb_agent extends uvm_agent;
  `uvm_component_utils(apb_agent)

  apb_agent_cfg cfg;
  virtual apb_if apb_vif;
  apb_sequencer sequencer;
  apb_driver driver;
  apb_monitor monitor;

  function new(string name = "apb_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(apb_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("APB_AGENT", "Cannot get apb_agent_cfg")
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", apb_vif))
      `uvm_fatal("APB_AGENT", "Cannot get apb_vif")
    if (!cfg.validate())
      `uvm_fatal("APB_AGENT", "Invalid apb_agent_cfg")

    uvm_config_db#(apb_agent_cfg)::set(this, "monitor", "cfg", cfg);
    uvm_config_db#(virtual apb_if)::set(this, "monitor", "apb_vif", apb_vif);
    monitor = apb_monitor::type_id::create("monitor", this);

    if (cfg.is_active == UVM_ACTIVE) begin
      uvm_config_db#(apb_agent_cfg)::set(this, "driver", "cfg", cfg);
      uvm_config_db#(virtual apb_if)::set(this, "driver", "apb_vif", apb_vif);
      sequencer = apb_sequencer::type_id::create("sequencer", this);
      driver = apb_driver::type_id::create("driver", this);
    end
  endfunction : build_phase

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (cfg.is_active == UVM_ACTIVE)
      driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction : connect_phase
endclass : apb_agent
