class spi_controller_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(spi_controller_scoreboard)
  uvm_analysis_imp #(spi_seq_item, spi_controller_scoreboard) spi_imp;
  function new(string name="spi_controller_scoreboard", uvm_component parent=null);
    super.new(name, parent);
    spi_imp = new("spi_imp", this);
  endfunction
  function void write(spi_seq_item tr);
    // TODO: Compare observed SPI output against the reference model.
  endfunction
endclass
