class spi_agent extends uvm_agent;
  `uvm_component_utils(spi_agent)

  spi_agent_cfg cfg;
  virtual spi_if spi_vif;
  spi_sequencer sequencer;
  spi_driver driver;
  spi_monitor monitor;

  function new(string name = "spi_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(spi_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("SPI_AGENT", "Cannot get spi_agent_cfg")
    if (!uvm_config_db#(virtual spi_if)::get(this, "", "spi_vif", spi_vif))
      `uvm_fatal("SPI_AGENT", "Cannot get spi_vif")
    if (!cfg.validate())
      `uvm_fatal("SPI_AGENT", "Invalid spi_agent_cfg")

    uvm_config_db#(spi_agent_cfg)::set(this, "monitor", "cfg", cfg);
    uvm_config_db#(virtual spi_if)::set(this, "monitor", "spi_vif", spi_vif);
    monitor = spi_monitor::type_id::create("monitor", this);

    if (cfg.is_active == UVM_ACTIVE) begin
      uvm_config_db#(spi_agent_cfg)::set(this, "driver", "cfg", cfg);
      uvm_config_db#(virtual spi_if)::set(this, "driver", "spi_vif", spi_vif);
      sequencer = spi_sequencer::type_id::create("sequencer", this);
      driver = spi_driver::type_id::create("driver", this);
    end
  endfunction : build_phase

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (cfg.is_active == UVM_ACTIVE)
      driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction : connect_phase
endclass : spi_agent
