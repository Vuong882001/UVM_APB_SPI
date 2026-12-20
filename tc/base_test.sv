// Common base test for all SPI controller UVM tests.
class base_test extends uvm_test;
  `uvm_component_utils(base_test)

  // Test scenario settings are owned by the test and shared downward.
  test_cfg test_cfg_h;

  // The test creates the environment but does not own its env configuration.
  spi_env spi_env_h;

  function new(string name = "base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    test_cfg_h = test_cfg::type_id::create("test_cfg_h");

    configure_test_cfg();

    if (!test_cfg_h.validate())
      `uvm_fatal("BASE_TEST_CFG", "Test scenario configuration is invalid")
    // Publish the test-level config for descendants such as sequences.
    uvm_config_db#(test_cfg)::set(this, "*", "test_cfg", test_cfg_h);

    spi_env_h = spi_env::type_id::create("spi_env", this);
  endfunction : build_phase

  // Runs in main_phase so each concrete test chooses scenario values there.
  virtual function void configure_test_cfg();
    // Override in a concrete test and assign test_cfg_h fields here.
  endfunction : configure_test_cfg

  virtual task main_phase(uvm_phase phase);
    super.main_phase(phase);
    phase.raise_objection(this, "base test scenario");
    run_test_body();
    phase.drop_objection(this, "base test scenario complete");
  endtask : main_phase

  // Override in a concrete test to start sequences and check results.
  virtual task run_test_body();
    `uvm_info("BASE_TEST", "No test scenario supplied", UVM_LOW)
    //User can write code here to start sequences and check results.

  endtask : run_test_body

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    `uvm_info("TOPOLOGY", "Printing UVM component topology...", UVM_NONE)
    uvm_top.print_topology();
  endfunction : end_of_elaboration_phase

  function void report_phase(uvm_phase phase);
    uvm_report_server report_server;
    int error_count;
    int fatal_count;

    super.report_phase(phase);

    report_server = uvm_report_server::get_server();
    error_count = report_server.get_severity_count(UVM_ERROR);
    fatal_count = report_server.get_severity_count(UVM_FATAL);

    if ((error_count > 0) || (fatal_count > 0)) begin
      `uvm_info("TEST_RESULT",
                $sformatf("TEST FAILED: errors=%0d fatals=%0d", error_count, fatal_count),
                UVM_NONE)
    end
    else begin
      `uvm_info("TEST_RESULT", "TEST PASSED", UVM_NONE)
    end
  endfunction : report_phase
endclass : base_test
