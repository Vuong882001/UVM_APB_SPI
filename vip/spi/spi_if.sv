// Resolved SPI pads with explicit external BFM drive enables.
interface spi_if;
  tri spi_sclk, spi_cs_n, spi_mosi, spi_miso;
  logic ext_master_enable, ext_sclk, ext_cs_n, ext_mosi;
  logic ext_slave_enable, ext_miso;

  assign spi_sclk = ext_master_enable ? ext_sclk : 1'bz;
  assign spi_cs_n = ext_master_enable ? ext_cs_n : 1'bz;
  assign spi_mosi = ext_master_enable ? ext_mosi : 1'bz;
  assign spi_miso = ext_slave_enable ? ext_miso : 1'bz;

  clocking slave_bfm_cb @(negedge spi_sclk);
    default input #1step output #1step;
    input spi_cs_n, spi_mosi;
    output ext_miso;
  endclocking

  modport dut(inout spi_sclk, spi_cs_n, spi_mosi, spi_miso);
  modport external_master(output ext_master_enable, ext_sclk, ext_cs_n, ext_mosi,
                          input spi_miso);
  modport external_slave(input spi_sclk, spi_cs_n, spi_mosi,
                         output ext_slave_enable, ext_miso, clocking slave_bfm_cb);
  modport monitor(input spi_sclk, spi_cs_n, spi_mosi, spi_miso);
endinterface
