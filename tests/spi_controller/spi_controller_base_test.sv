class spi_controller_base_test extends uvm_test;
  `uvm_component_utils(spi_controller_base_test)

  spi_controller_test_cfg test_cfg;
  spi_controller_env env;

  //Handle interface
  virtual apb_if apb_vif;
  virtual spi_if spi_vif;
  virtual irq_if irq_vif;

  function new(string name = "spi_controller_base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    //Get vif
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", apb_vif))
      `uvm_fatal("CTRL_TEST", "Cannot get apb_vif from tb_top")
    if (!uvm_config_db#(virtual spi_if)::get(this, "", "spi_vif", spi_vif))
      `uvm_fatal("CTRL_TEST", "Cannot get spi_vif from tb_top")
    if (!uvm_config_db#(virtual irq_if)::get(this, "", "irq_vif", irq_vif))
      `uvm_fatal("CTRL_TEST", "Cannot get irq_vif from tb_top")

    test_cfg = spi_controller_test_cfg::type_id::create("test_cfg");
    //Set vif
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
    `uvm_info("BASE_TEST", "Start base test", UVM_LOW)
    #200;
    `uvm_info("BASE_TEST", "End base test", UVM_LOW)
  endtask : run_test_body

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction : end_of_elaboration_phase

//--------------------------------------------------------
// Report phase
//--------------------------------------------------------
 function void report_phase(uvm_phase phase);
  uvm_report_server report;
  super.report_phase(phase);
  report = uvm_report_server::get_server();

  // Check test result
  if ((report.get_severity_count(UVM_ERROR) == 0) &&
      (report.get_severity_count(UVM_FATAL) == 0)) begin

    $display("\n\n");
    $display("\t                    _____________________________________");
    $display("\t                   /                                     \\");
    $display("\t ////////////////////.          TEST PASSED            ./////////////////////");
    $display("\t                   \\_____________________________________/");
  end
  else begin

    $display("\n");
    $display("\t                          _________________________");
    $display("\t                         X                         X");
    $display("\t///////////////////XXXXXX       TEST FAILED         XXXXXX///////////////////");
    $display("\t                         X_________________________X");
    $display("\n");

  end

  // Report summary
  $display("\n");
  $display("                              Summary");
  $display("-----------------------------------------------------------------------------");
  $display("   UVM_FATAL Count   : %3d", report.get_severity_count(UVM_FATAL));
  $display("   UVM_ERROR Count   : %3d", report.get_severity_count(UVM_ERROR));
  $display("   UVM_WARNING Count : %3d", report.get_severity_count(UVM_WARNING));
  $display("   UVM_INFO Count    : %3d", report.get_severity_count(UVM_INFO));
  $display("-----------------------------------------------------------------------------");

 endfunction : report_phase

endclass : spi_controller_base_test
