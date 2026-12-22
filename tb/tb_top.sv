module tb_top;
  timeunit 1ns;
  timeprecision 1ps;

  import uvm_pkg::*;
  import apb_pkg::*;
  import spi_pkg::*;
  import spi_controller_env_pkg::*;
  import spi_controller_test_pkg::*;

  apb_if apb_vif();
  spi_if spi_vif();

  spi_controller_env_cfg env_cfg;
  apb_agent_cfg          apb_cfg;
  spi_agent_cfg          spi_cfg;

  initial begin
    apb_vif.clk   = 1'b0;
    apb_vif.rst_n = 1'b0;
    forever #5 apb_vif.clk = ~apb_vif.clk;
  end

  initial begin
    spi_vif.ext_master_enable = 1'b0;
    spi_vif.ext_sclk          = 1'b0;
    spi_vif.ext_cs_n          = 1'b1;
    spi_vif.ext_mosi          = 1'b0;
    spi_vif.ext_slave_enable  = 1'b0;
    spi_vif.ext_miso          = 1'b0;
  end

  initial begin
    apb_cfg = apb_agent_cfg::type_id::create("apb_cfg");
    apb_cfg.vif = apb_vif;
    apb_cfg.is_active = UVM_ACTIVE;

    spi_cfg = spi_agent_cfg::type_id::create("spi_cfg");
    spi_cfg.vif = spi_vif;
    spi_cfg.is_active = UVM_PASSIVE;

    env_cfg = spi_controller_env_cfg::type_id::create("env_cfg");
    env_cfg.apb_cfg = apb_cfg;
    env_cfg.spi_cfg = spi_cfg;

    uvm_config_db#(spi_controller_env_cfg)::set(
      null, "uvm_test_top", "env_cfg", env_cfg
    );

    repeat (3) @(posedge apb_vif.clk);
    apb_vif.rst_n = 1'b1;

    run_test("spi_controller_base_test");
  end
endmodule
