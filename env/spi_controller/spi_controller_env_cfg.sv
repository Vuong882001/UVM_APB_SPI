class spi_controller_env_cfg extends uvm_object;
  `uvm_object_utils(spi_controller_env_cfg)
  apb_agent_cfg apb_cfg;
  spi_agent_cfg spi_cfg;
  bit has_scoreboard = 1;
  bit has_coverage = 1;
  function new(string name="spi_controller_env_cfg");
    super.new(name);
  endfunction
  function void validate();
    if (apb_cfg == null) `uvm_fatal("CTRL_CFG", "apb_cfg is null")
    if (spi_cfg == null) `uvm_fatal("CTRL_CFG", "spi_cfg is null")
    apb_cfg.validate();
    spi_cfg.validate();
  endfunction
endclass
