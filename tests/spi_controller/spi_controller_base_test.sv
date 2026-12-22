class spi_controller_base_test extends uvm_test;
  `uvm_component_utils(spi_controller_base_test)

  spi_controller_test_cfg test_cfg;
  spi_controller_env env;

  function new(string name = "spi_controller_base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    virtual apb_if apb_vif;
    virtual spi_if spi_vif;
    virtual irq_if irq_vif;

    super.build_phase(phase);

    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", apb_vif))
      `uvm_fatal("CTRL_TEST", "Cannot get apb_vif from tb_top")
    if (!uvm_config_db#(virtual spi_if)::get(this, "", "spi_vif", spi_vif))
      `uvm_fatal("CTRL_TEST", "Cannot get spi_vif from tb_top")
    if (!uvm_config_db#(virtual irq_if)::get(this, "", "irq_vif", irq_vif))
      `uvm_fatal("CTRL_TEST", "Cannot get irq_vif from tb_top")

    test_cfg = spi_controller_test_cfg::type_id::create("test_cfg");
    uvm_config_db#(spi_controller_test_cfg)::set(this, "env*", "test_cfg", test_cfg);

    // Forward VIFs to the environment; the environment creates env_cfg and agent configs.
    uvm_config_db#(virtual apb_if)::set(this, "env", "apb_vif", apb_vif);
    uvm_config_db#(virtual spi_if)::set(this, "env", "spi_vif", spi_vif);
    uvm_config_db#(virtual irq_if)::set(this, "env", "irq_vif", irq_vif);

    env = spi_controller_env::type_id::create("env", this);
  endfunction : build_phase

  virtual function void configure_test_cfg();
    // Concrete tests choose all scenario values before starting sequences.
  endfunction : configure_test_cfg

  virtual task main_phase(uvm_phase phase);
    super.main_phase(phase);
    phase.raise_objection(this, "SPI controller test scenario");
    configure_test_cfg();
    if (!test_cfg.validate())
      `uvm_fatal("CTRL_TEST_CFG", "Test configuration validation failed")
    run_test_body();
    phase.drop_objection(this, "SPI controller test scenario complete");
  endtask : main_phase

  virtual task run_test_body();
    `uvm_info("CTRL_TEST", "No scenario supplied by the derived test", UVM_LOW)
  endtask : run_test_body

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction : end_of_elaboration_phase

  function void report_phase(uvm_phase phase);
    uvm_report_server report_server;
    super.report_phase(phase);
    report_server = uvm_report_server::get_server();
    if ((report_server.get_severity_count(UVM_ERROR) != 0) ||
        (report_server.get_severity_count(UVM_FATAL) != 0))
      `uvm_info("TEST_RESULT", "TEST FAILED", UVM_NONE)
    else
      `uvm_info("TEST_RESULT", "TEST PASSED", UVM_NONE)
  endfunction : report_phase
endclass : spi_controller_base_test
