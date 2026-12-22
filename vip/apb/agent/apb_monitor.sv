class apb_monitor extends uvm_monitor;
  `uvm_component_utils(apb_monitor)
  uvm_analysis_port #(apb_seq_item) ap;

  function new(string name="apb_monitor", uvm_component parent=null);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction
  // TODO: Sample completed APB transfers and publish one transaction per transfer.
endclass
