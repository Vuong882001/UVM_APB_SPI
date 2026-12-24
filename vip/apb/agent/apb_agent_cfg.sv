class apb_agent_cfg extends uvm_object;
  `uvm_object_utils(apb_agent_cfg)

  // Configuration policy only. The APB VIF is passed separately.
  uvm_active_passive_enum is_active = UVM_ACTIVE;

  function new(string name = "apb_agent_cfg");
    super.new(name);
  endfunction : new

  function bit validate();
    if ((is_active != UVM_ACTIVE) && (is_active != UVM_PASSIVE)) begin
      `uvm_error("APB_CFG", "is_active must be UVM_ACTIVE or UVM_PASSIVE")
      return 1'b0;
    end
    return 1'b1;
  endfunction : validate
endclass : apb_agent_cfg
