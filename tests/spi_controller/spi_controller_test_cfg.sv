class spi_controller_test_cfg extends uvm_object;
  bit dut_master_mode = 1'b1;
  logic [15:0] spi_divider = 16'd0;
  bit completion_irq_enable = 1'b1;
  logic [7:0] dut_tx_data;
  logic [7:0] expected_rx_data;
  int unsigned apb_timeout_cycles = 1000;
  int unsigned spi_timeout_cycles = 100000;

  `uvm_object_utils_begin(spi_controller_test_cfg)
    `uvm_field_int(dut_master_mode, UVM_DEFAULT)
    `uvm_field_int(spi_divider, UVM_DEFAULT)
    `uvm_field_int(completion_irq_enable, UVM_DEFAULT)
    `uvm_field_int(dut_tx_data, UVM_DEFAULT | UVM_HEX)
    `uvm_field_int(expected_rx_data, UVM_DEFAULT | UVM_HEX)
    `uvm_field_int(apb_timeout_cycles, UVM_DEFAULT)
    `uvm_field_int(spi_timeout_cycles, UVM_DEFAULT)
  `uvm_object_utils_end

  function new(string name = "spi_controller_test_cfg");
    super.new(name);
  endfunction : new

  function bit validate();
    bit valid = 1'b1;
    if (apb_timeout_cycles == 0) begin
      `uvm_error("CTRL_TEST_CFG", "apb_timeout_cycles must be greater than zero")
      valid = 1'b0;
    end
    if (spi_timeout_cycles == 0) begin
      `uvm_error("CTRL_TEST_CFG", "spi_timeout_cycles must be greater than zero")
      valid = 1'b0;
    end
    return valid;
  endfunction : validate
endclass : spi_controller_test_cfg
