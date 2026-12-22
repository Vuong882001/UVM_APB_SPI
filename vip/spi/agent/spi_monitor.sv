class spi_monitor extends uvm_monitor;
  `uvm_component_utils(spi_monitor)

  spi_agent_cfg cfg;
  uvm_analysis_port #(spi_seq_item) ap;

  function new(string name = "spi_monitor", uvm_component parent = null);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("SPI_MON", "Cannot get spi_agent_cfg")
    cfg.validate();
  endfunction : build_phase

  // TODO: Decode complete SPI frames and publish observed transactions.
endclass : spi_monitor
