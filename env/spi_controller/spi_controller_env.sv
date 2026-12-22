class spi_controller_env extends uvm_env;
  `uvm_component_utils(spi_controller_env)
  spi_controller_env_cfg cfg;
  apb_agent apb;
  spi_agent spi;
  spi_controller_virtual_sequencer vseqr;
  spi_controller_scoreboard scoreboard;

  function new(string name="spi_controller_env", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_controller_env_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("CTRL_ENV", "Cannot get spi_controller_env_cfg")
    cfg.validate();

    uvm_config_db#(apb_agent_cfg)::set(this, "apb", "cfg", cfg.apb_cfg);
    uvm_config_db#(spi_agent_cfg)::set(this, "spi", "cfg", cfg.spi_cfg);
    apb = apb_agent::type_id::create("apb", this);
    spi = spi_agent::type_id::create("spi", this);
    vseqr = spi_controller_virtual_sequencer::type_id::create("vseqr", this);
    if (cfg.has_scoreboard)
      scoreboard = spi_controller_scoreboard::type_id::create("scoreboard", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vseqr.apb_sqr = apb.sequencer;
    vseqr.spi_sqr = spi.sequencer;
    if (scoreboard != null)
      spi.monitor.ap.connect(scoreboard.spi_imp);
  endfunction
endclass
