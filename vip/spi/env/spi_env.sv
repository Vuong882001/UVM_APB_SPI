class spi_env extends uvm_env;
  `uvm_component_utils(spi_env)
  spi_env_cfg cfg;
  spi_agent agent;
  function new(string name="spi_env", uvm_component parent=null);
    super.new(name, parent);
  endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_env_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("SPI_ENV", "Cannot get spi_env_cfg")
    if (cfg.agent_cfg == null)
      `uvm_fatal("SPI_ENV", "agent_cfg is null")
    uvm_config_db#(spi_agent_cfg)::set(this, "agent", "cfg", cfg.agent_cfg);
    agent = spi_agent::type_id::create("agent", this);
  endfunction
endclass
