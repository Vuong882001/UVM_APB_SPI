class spi_driver extends uvm_driver #(spi_seq_item);
  `uvm_component_utils(spi_driver)
  spi_agent_cfg cfg;
  function new(string name="spi_driver", uvm_component parent=null);
    super.new(name, parent);
  endfunction
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(spi_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("SPI_DRV", "Cannot get spi_agent_cfg")
    cfg.validate();
  endfunction
  task run_phase(uvm_phase phase);
    spi_seq_item req;
    forever begin
      seq_item_port.get_next_item(req);
      // TODO: Implement mode/CPOL/CPHA/bit-order-aware SPI pin driving.
      seq_item_port.item_done();
    end
  endtask
endclass
