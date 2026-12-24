class spi_driver extends uvm_driver #(spi_seq_item);
  `uvm_component_utils(spi_driver)

  spi_agent_cfg cfg;
  virtual spi_if spi_vif;

  function new(string name = "spi_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("SPI_DRV", "Cannot get spi_agent_cfg")
    if (!uvm_config_db#(virtual spi_if)::get(this, "", "spi_vif", spi_vif))
      `uvm_fatal("SPI_DRV", "Cannot get spi_vif")
    if (!cfg.validate())
      `uvm_fatal("SPI_DRV", "Invalid spi_agent_cfg")
  endfunction : build_phase

  task run_phase(uvm_phase phase);
    spi_seq_item req;
    forever begin
      seq_item_port.get_next_item(req);
      // TODO: Drive SPI frames through spi_vif.
      seq_item_port.item_done();
    end
  endtask : run_phase
endclass : spi_driver
