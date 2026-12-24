class apb_monitor extends uvm_monitor;
  `uvm_component_utils(apb_monitor)

  apb_agent_cfg cfg;
  virtual apb_if apb_vif;
  uvm_analysis_port #(apb_seq_item) ap;

  function new(string name = "apb_monitor", uvm_component parent = null);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(apb_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("APB_MON", "Cannot get apb_agent_cfg")
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", apb_vif))
      `uvm_fatal("APB_MON", "Cannot get apb_vif")
    if (!cfg.validate())
      `uvm_fatal("APB_MON", "Invalid apb_agent_cfg")
  endfunction : build_phase

  // TODO: Sample completed APB transfers and publish one transaction per transfer.
endclass : apb_monitor
