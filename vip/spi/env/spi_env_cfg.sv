class spi_env_cfg extends uvm_object;
  `uvm_object_utils(spi_env_cfg)
  spi_agent_cfg agent_cfg;
  function new(string name="spi_env_cfg");
    super.new(name);
  endfunction
endclass
