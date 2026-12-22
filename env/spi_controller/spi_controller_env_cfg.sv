class spi_controller_env_cfg extends uvm_object;
  `uvm_object_utils(spi_controller_env_cfg)

  apb_agent_cfg apb_cfg;
  spi_agent_cfg spi_cfg;
  virtual irq_if irq_vif;
  bit has_scoreboard = 1'b1;
  bit has_coverage = 1'b1;

  function new(string name = "spi_controller_env_cfg");
    super.new(name);
  endfunction : new

  function bit validate();
    bit valid = 1'b1;

    if (apb_cfg == null) begin
      `uvm_error("CTRL_CFG", "apb_cfg is null")
      valid = 1'b0;
    end else begin
      apb_cfg.validate();
    end

    if (spi_cfg == null) begin
      `uvm_error("CTRL_CFG", "spi_cfg is null")
      valid = 1'b0;
    end else begin
      spi_cfg.validate();
    end

    if (irq_vif == null) begin
      `uvm_error("CTRL_CFG", "irq_vif was not provided")
      valid = 1'b0;
    end

    return valid;
  endfunction : validate
endclass : spi_controller_env_cfg
