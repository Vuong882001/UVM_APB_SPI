// Register offsets shared by RTL, UVM, and the standalone smoke test.
package spi_controller_reg_pkg;
  localparam logic [31:0] SPI_REG_CTRL       = 32'h0000_0000;
  localparam logic [31:0] SPI_REG_STATUS     = 32'h0000_0004;
  localparam logic [31:0] SPI_REG_TXDATA     = 32'h0000_0008;
  localparam logic [31:0] SPI_REG_RXDATA     = 32'h0000_000c;
  localparam logic [31:0] SPI_REG_DIVIDER    = 32'h0000_0010;
  localparam logic [31:0] SPI_REG_CONFIG     = 32'h0000_0014;
  localparam logic [31:0] SPI_REG_IRQ_ENABLE = 32'h0000_0018;
  localparam logic [31:0] SPI_REG_IRQ_STATUS = 32'h0000_001c;
endpackage : spi_controller_reg_pkg
