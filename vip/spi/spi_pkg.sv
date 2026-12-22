package spi_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Compile order: transaction -> config -> sequencer -> driver -> monitor -> agent -> env.
  `include "spi_seq_item.sv"
  `include "spi_agent_cfg.sv"
  `include "spi_sequencer.sv"
  `include "spi_driver.sv"
  `include "spi_monitor.sv"
  `include "spi_agent.sv"
  `include "spi_env_cfg.sv"
  `include "spi_env.sv"
endpackage
