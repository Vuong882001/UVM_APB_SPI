class spi_seq_item extends uvm_sequence_item;
  rand bit [7:0] data;
  rand bit       read_not_write;
  `uvm_object_utils_begin(spi_seq_item)
    `uvm_field_int(data, UVM_DEFAULT | UVM_HEX)
    `uvm_field_int(read_not_write, UVM_DEFAULT)
  `uvm_object_utils_end
  function new(string name="spi_seq_item");
    super.new(name);
  endfunction
endclass
