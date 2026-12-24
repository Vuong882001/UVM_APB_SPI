class spi_controller_env extends uvm_env;
  `uvm_component_utils(spi_controller_env)

  spi_controller_env_cfg cfg;
  apb_agent apb;
  spi_agent spi;
  spi_controller_virtual_sequencer vseqr;
  spi_controller_scoreboard scoreboard;

  virtual apb_if apb_vif;
  virtual spi_if spi_vif;
  virtual irq_if irq_vif;

  function new(string name = "spi_controller_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // The DUT environment owns its config and receives only its VIFs from the test.
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", apb_vif))
      `uvm_fatal("CTRL_ENV", "Cannot get apb_vif")
    if (!uvm_config_db#(virtual spi_if)::get(this, "", "spi_vif", spi_vif))
      `uvm_fatal("CTRL_ENV", "Cannot get spi_vif")
    if (!uvm_config_db#(virtual irq_if)::get(this, "", "irq_vif", irq_vif))
      `uvm_fatal("CTRL_ENV", "Cannot get irq_vif")

    cfg = spi_controller_env_cfg::type_id::create("cfg");
    cfg.apb_cfg = apb_agent_cfg::type_id::create("apb_cfg");
    cfg.spi_cfg = spi_agent_cfg::type_id::create("spi_cfg");

    configure_env_cfg();
    if (!cfg.validate())
      `uvm_fatal("CTRL_ENV", "spi_controller_env_cfg validation failed")

    // Set each config object and VIF as independent resources for its agent.
    uvm_config_db#(apb_agent_cfg)::set(this, "apb", "cfg", cfg.apb_cfg);
    uvm_config_db#(virtual apb_if)::set(this, "apb", "apb_vif", apb_vif);
    uvm_config_db#(spi_agent_cfg)::set(this, "spi", "cfg", cfg.spi_cfg);
    uvm_config_db#(virtual spi_if)::set(this, "spi", "spi_vif", spi_vif);

    apb = apb_agent::type_id::create("apb", this);
    spi = spi_agent::type_id::create("spi", this);
    vseqr = spi_controller_virtual_sequencer::type_id::create("vseqr", this);
    if (cfg.has_scoreboard)
      scoreboard = spi_controller_scoreboard::type_id::create("scoreboard", this);
  endfunction : build_phase

  // Derived DUT environments can select agent modes and optional components.
  virtual function void configure_env_cfg();
  endfunction : configure_env_cfg

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vseqr.apb_sqr = apb.sequencer;
    vseqr.spi_sqr = spi.sequencer;
    if (scoreboard != null)
      spi.monitor.ap.connect(scoreboard.spi_imp);
  endfunction : connect_phase

  virtual task reset_phase(uvm_phase phase);
    super.reset_phase(phase);
    wait (apb_vif.rst_n === 1'b1);
  endtask : reset_phase
endclass : spi_controller_env
