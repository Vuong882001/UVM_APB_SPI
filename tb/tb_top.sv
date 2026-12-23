// HDL top: instantiate interfaces, clock/reset, and the DUT.
`timescale 1ns/1ps
module tb_top;

  //Instance interface
  apb_if apb();
  spi_if spi();
  irq_if intr();

  //Generate rst and clk
  initial begin
    apb.rst_n = 1'b0;
    $display("[%0t] TB_TOP: reset ASSERTED (rst_n=0)", $time);
    apb.clk = 1'b0;
    #100;
    apb.rst_n = 1'b1;
    $display("[%0t] TB_TOP: reset DEASSERTED (rst_n=1)", $time);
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

  dut_spi_top dut (
    .clk(apb.clk), .rst_n(apb.rst_n),
    .psel(apb.psel), .penable(apb.penable), .pwrite(apb.pwrite),
    .paddr(apb.paddr), .pwdata(apb.pwdata), .prdata(apb.prdata),
    .pready(apb.pready), .pslverr(apb.pslverr),
    .spi_sclk(spi.spi_sclk), .spi_cs_n(spi.spi_cs_n),
    .spi_mosi(spi.spi_mosi), .spi_miso(spi.spi_miso),
    .irq(intr.irq)
  );

  uvm_tb_top uvm_tb_top_i (
    .apb(apb),
    .spi(spi),
    .intr(intr)
  );
endmodule : tb_top
