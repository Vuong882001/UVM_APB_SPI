class spi_agent_cfg extends uvm_object;
  `uvm_object_utils(spi_agent_cfg)
  virtual spi_if vif;
  uvm_active_passive_enum is_active = UVM_ACTIVE;
  function new(string name="spi_agent_cfg");
    super.new(name);
  endfunction
  function void validate();
    if (vif == null)
      `uvm_fatal("SPI_CFG", "SPI virtual interface is not configured")
  endfunction
endclass
