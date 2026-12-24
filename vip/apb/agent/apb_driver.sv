class apb_driver extends uvm_driver #(apb_seq_item);
  `uvm_component_utils(apb_driver)

  apb_agent_cfg cfg;
  virtual apb_if apb_vif;

  function new(string name = "apb_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(apb_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("APB_DRV", "Cannot get apb_agent_cfg")
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", apb_vif))
      `uvm_fatal("APB_DRV", "Cannot get apb_vif")
    if (!cfg.validate())
      `uvm_fatal("APB_DRV", "Invalid apb_agent_cfg")
  endfunction : build_phase

  task run_phase(uvm_phase phase);
    apb_seq_item req;
    forever begin
      seq_item_port.get_next_item(req);
      // TODO: Drive APB setup/access phases through apb_vif.
      seq_item_port.item_done();
    end
  endtask : run_phase
endclass : apb_driver
