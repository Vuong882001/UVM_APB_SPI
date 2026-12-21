// UVM environment for the SPI controller.
class spi_env extends uvm_env;
  `uvm_component_utils(spi_env)

  spi_env_cfg   spi_cfg;
  apb_agent_cfg apb_cfg;
  apb_agent     apb_agent_h;

  function new(string name = "spi_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // base_test forwards the VIFs to this environment. The environment owns
    // spi_env_cfg and gets each VIF into that config object.
    spi_cfg = spi_env_cfg::type_id::create("spi_cfg");

    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", spi_cfg.apb_vif))
      `uvm_fatal("SPI_ENV_CFG", "tb_top did not provide apb_vif")

    if (!uvm_config_db#(virtual spi_if)::get(this, "", "spi_vif", spi_cfg.spi_vif))
      `uvm_fatal("SPI_ENV_CFG", "tb_top did not provide spi_vif")

    if (!uvm_config_db#(virtual irq_if)::get(this, "", "irq_vif", spi_cfg.irq_vif))
      `uvm_fatal("SPI_ENV_CFG", "tb_top did not provide irq_vif")

    if (!spi_cfg.validate())
      `uvm_fatal("SPI_ENV_CFG", "spi_cfg validation failed")

    `uvm_info("SPI_ENV_CFG",
              $sformatf("Loaded SPI environment config (APB active=%0d, SPI active=%0d, scoreboard=%0b, coverage=%0b)",
                        spi_cfg.apb_agent_active, spi_cfg.spi_agent_active,
                        spi_cfg.has_scoreboard, spi_cfg.has_coverage),
              UVM_LOW)

    if (spi_cfg.has_apb_agent) begin
      apb_cfg = apb_agent_cfg::type_id::create("apb_cfg");
      apb_cfg.vif       = spi_cfg.apb_vif;
      apb_cfg.is_active = spi_cfg.apb_agent_active;

      if (!apb_cfg.validate())
        `uvm_fatal("APB_AGENT_CFG", "APB agent configuration is invalid")

      // Pass the APB VIF and active/passive mode down to the child agent.
      // apb_agent gets this cfg, then forwards its VIF to driver/monitor.
      uvm_config_db#(apb_agent_cfg)::set(this, "apb_agent_h", "cfg", apb_cfg);
      apb_agent_h = apb_agent::type_id::create("apb_agent_h", this);
    end
  endfunction : build_phase

  // Hold the reset phase until the DUT has left reset.
  virtual task reset_phase(uvm_phase phase);
    super.reset_phase(phase);
    wait (spi_cfg.apb_vif.rst_n === 1'b1);
  endtask : reset_phase

endclass : spi_env
