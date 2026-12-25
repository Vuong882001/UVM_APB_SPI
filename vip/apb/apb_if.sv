// APB3 interface. Kept in the VIP so the protocol package can be reused.
interface apb_if;
  logic clk, rst_n;
  logic psel, penable, pwrite;
  logic [31:0] paddr;
  logic [31:0] pwdata, prdata;
  logic pready, pslverr;

  clocking driver_cb @(negedge clk);
    default input #1step output #1step;
    input rst_n;
    output psel, penable, pwrite, paddr, pwdata;
    input prdata, pready, pslverr;
  endclocking

  clocking monitor_cb @(posedge clk);
    default input #1step;
    input rst_n, psel, penable, pwrite, paddr, pwdata;
    input prdata, pready, pslverr;
  endclocking

  modport dut(input clk, rst_n, psel, penable, pwrite, paddr, pwdata,
              output prdata, pready, pslverr);
  modport master(clocking driver_cb);
  modport monitor(clocking monitor_cb);
endinterface
