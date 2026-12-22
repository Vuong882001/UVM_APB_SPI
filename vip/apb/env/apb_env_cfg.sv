class apb_env_cfg extends uvm_object;
  `uvm_object_utils(apb_env_cfg)
  apb_agent_cfg agent_cfg;
  function new(string name="apb_env_cfg");
    super.new(name);
  endfunction
endclass
