class apb_env extends uvm_env;
  `uvm_component_utils(apb_env)
  apb_env_cfg cfg;
  apb_agent agent;

  function new(string name="apb_env", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(apb_env_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("APB_ENV", "Cannot get apb_env_cfg")
    if (cfg.agent_cfg == null)
      `uvm_fatal("APB_ENV", "agent_cfg is null")
    uvm_config_db#(apb_agent_cfg)::set(this, "agent", "cfg", cfg.agent_cfg);
    agent = apb_agent::type_id::create("agent", this);
  endfunction
endclass
