class spi_agent extends uvm_agent;
  `uvm_component_utils(spi_agent)
  spi_agent_cfg cfg;
  spi_sequencer sequencer;
  spi_driver driver;
  spi_monitor monitor;
  function new(string name="spi_agent", uvm_component parent=null);
    super.new(name, parent);
  endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("SPI_AGENT", "Cannot get spi_agent_cfg")
    cfg.validate();
    uvm_config_db#(spi_agent_cfg)::set(this, "monitor", "cfg", cfg);
    monitor = spi_monitor::type_id::create("monitor", this);
    if (cfg.is_active == UVM_ACTIVE) begin
      sequencer = spi_sequencer::type_id::create("sequencer", this);
      driver = spi_driver::type_id::create("driver", this);
      uvm_config_db#(spi_agent_cfg)::set(this, "driver", "cfg", cfg);
    end
  endfunction
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (cfg.is_active == UVM_ACTIVE)
      driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction
endclass
