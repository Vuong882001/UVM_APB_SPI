// Per-test scenario settings for the SPI controller.
// These values describe the programming and expected data for one transfer.
import uvm_pkg::*;
`include "uvm_macros.svh"

class test_cfg extends uvm_object;
  // DUT SPI role and master clock divider. A configured divider of zero is
  // legal and is interpreted by the DUT as an effective divider of one.
  bit          dut_master_mode       = 1'b1;
  logic [15:0]  spi_divider           = 16'd2;

  // One-byte full-duplex transfer data.
  logic [7:0]   dut_tx_data;
  logic [7:0]   expected_rx_data;

  // Completion interrupt behavior.
  bit          completion_irq_enable = 1'b1;
  bit          expect_completion_irq = 1'b1;

  // Bounds used by future APB/SPI sequences while waiting for completion.
  int unsigned apb_timeout_cycles    = 1000;
  int unsigned spi_timeout_cycles    = 100000;

  `uvm_object_utils_begin(test_cfg)
    `uvm_field_int(dut_master_mode,       UVM_DEFAULT)
    `uvm_field_int(spi_divider,           UVM_DEFAULT)
    `uvm_field_int(dut_tx_data,           UVM_DEFAULT)
    `uvm_field_int(expected_rx_data,      UVM_DEFAULT)
    `uvm_field_int(completion_irq_enable, UVM_DEFAULT)
    `uvm_field_int(expect_completion_irq, UVM_DEFAULT)
    `uvm_field_int(apb_timeout_cycles,    UVM_DEFAULT)
    `uvm_field_int(spi_timeout_cycles,    UVM_DEFAULT)
  `uvm_object_utils_end

  function new(string name = "test_cfg");
    super.new(name);
  endfunction : new

  // Check scenario values before the environment is constructed.
  function bit validate();
    bit valid = 1'b1;

    if (apb_timeout_cycles == 0) begin
      `uvm_error("TEST_CFG", "apb_timeout_cycles must be greater than zero")
      valid = 1'b0;
    end

    if (spi_timeout_cycles == 0) begin
      `uvm_error("TEST_CFG", "spi_timeout_cycles must be greater than zero")
      valid = 1'b0;
    end

    return valid;
  endfunction : validate
endclass : test_cfg
