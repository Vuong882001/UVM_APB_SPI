// HDL top: instantiate interfaces, clock/reset, and the DUT.
`timescale 1ns/1ps
module tb_top;

  //Instance interface
  apb_if apb();
  spi_if spi();
  irq_if intr();
  logic core_sclk_o, core_cs_n_o, core_mosi_o, core_miso_o;
  logic core_sclk_oe, core_cs_n_oe, core_mosi_oe, core_miso_oe;

  //Generate rst and clk
  initial begin
    apb.rst_n = 1'b0;
    $display("[%0t] TB_TOP: reset ASSERTED (rst_n=0)", $time);
    repeat (10) @(posedge apb.clk);
    @(negedge apb.clk);
    apb.rst_n = 1'b1;
    $display("[%0t] TB_TOP: reset DEASSERTED (rst_n=1)", $time);
  end

  initial begin
   apb.clk = 1'b0;
  end

  always #5 apb.clk = ~apb.clk;

  // Release the resolved SPI bus until an external BFM drives it.
  initial begin
    spi.ext_master_enable = 1'b0;
    spi.ext_sclk = 1'b0;
    spi.ext_cs_n = 1'b1;
    spi.ext_mosi = 1'b0;
    spi.ext_slave_enable = 1'b0;
    spi.ext_miso = 1'b0;
  end

  // Verification-side pad resolution. The delivered RTL remains tri-state free.
  assign spi.spi_sclk = core_sclk_oe ? core_sclk_o : 1'bz;
  assign spi.spi_cs_n = core_cs_n_oe ? core_cs_n_o : 1'bz;
  assign spi.spi_mosi = core_mosi_oe ? core_mosi_o : 1'bz;
  assign spi.spi_miso = core_miso_oe ? core_miso_o : 1'bz;

  spi_controller_core dut (
    .clk(apb.clk), .rst_n(apb.rst_n),
    .psel(apb.psel), .penable(apb.penable), .pwrite(apb.pwrite),
    .paddr(apb.paddr), .pwdata(apb.pwdata), .prdata(apb.prdata),
    .pready(apb.pready), .pslverr(apb.pslverr),
    .spi_sclk_i(spi.spi_sclk), .spi_cs_n_i(spi.spi_cs_n),
    .spi_mosi_i(spi.spi_mosi), .spi_miso_i(spi.spi_miso),
    .spi_sclk_o(core_sclk_o), .spi_cs_n_o(core_cs_n_o),
    .spi_mosi_o(core_mosi_o), .spi_miso_o(core_miso_o),
    .spi_sclk_oe(core_sclk_oe), .spi_cs_n_oe(core_cs_n_oe),
    .spi_mosi_oe(core_mosi_oe), .spi_miso_oe(core_miso_oe),
    .irq(intr.irq)
  );

  uvm_tb_top uvm_tb_top_i (
    .apb(apb),
    .spi(spi),
    .intr(intr)
  );
endmodule : tb_top
