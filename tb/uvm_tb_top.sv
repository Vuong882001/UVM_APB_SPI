// UVM top: publish interface handles and start the selected UVM test.
`timescale 1ns/1ps
module uvm_tb_top (
  apb_if apb,
  spi_if spi,
  irq_if intr
);
  import uvm_pkg::*;
  import tb_top_pkg::*;

  initial begin
    //Set vif
    uvm_config_db#(virtual apb_if)::set(null, "uvm_test_top", "apb_vif", apb);
    uvm_config_db#(virtual spi_if)::set(null, "uvm_test_top", "spi_vif", spi);
    uvm_config_db#(virtual irq_if)::set(null, "uvm_test_top", "irq_vif", intr);
    //Run test
    run_test();
  end
endmodule : uvm_tb_top
