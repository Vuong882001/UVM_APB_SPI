class spi_monitor extends uvm_monitor;
  `uvm_component_utils(spi_monitor)
  uvm_analysis_port #(spi_seq_item) ap;
  function new(string name="spi_monitor", uvm_component parent=null);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction
  // TODO: Decode complete SPI frames and publish observed transactions.
endclass
