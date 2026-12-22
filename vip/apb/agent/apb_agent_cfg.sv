class apb_agent_cfg extends uvm_object;
  `uvm_object_utils(apb_agent_cfg)
  virtual apb_if vif;
  uvm_active_passive_enum is_active = UVM_ACTIVE;

  function new(string name="apb_agent_cfg");
    super.new(name);
  endfunction

  function void validate();
    if (vif == null)
      `uvm_fatal("APB_CFG", "APB virtual interface is not configured")
  endfunction
endclass
