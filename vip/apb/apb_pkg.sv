package apb_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Compile order: transaction -> config -> sequencer -> driver -> monitor -> agent -> env.
  `include "apb_seq_item.sv"
  `include "apb_agent_cfg.sv"
  `include "apb_sequencer.sv"
  `include "apb_driver.sv"
  `include "apb_monitor.sv"
  `include "apb_agent.sv"
  `include "apb_env_cfg.sv"
  `include "apb_env.sv"
endpackage
