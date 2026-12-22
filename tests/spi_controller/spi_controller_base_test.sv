class spi_controller_base_test extends uvm_test;
  `uvm_component_utils(spi_controller_base_test)
  spi_controller_env env;
  spi_controller_env_cfg env_cfg;
  function new(string name="spi_controller_base_test", uvm_component parent=null);
    super.new(name, parent);
  endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_controller_env_cfg)::get(this, "", "env_cfg", env_cfg))
      `uvm_fatal("CTRL_TEST", "Set env_cfg before creating the test")
    uvm_config_db#(spi_controller_env_cfg)::set(this, "env", "cfg", env_cfg);
    env = spi_controller_env::type_id::create("env", this);
  endfunction
endclass
