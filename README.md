# SPI Controller UVM Verification

The repository separates reusable protocol VIP from the SPI-controller integration environment and test scenarios.

## Layout

- `vip/apb`: reusable APB interface and agent.
- `vip/spi`: reusable SPI interface and agent.
- `env/spi_controller`: DUT-specific environment, virtual sequencer, and scoreboard.
- `tests/spi_controller`: test configuration and test classes.
- `tb`: HDL top and DUT-side interrupt interface.
- `rtl`: authoritative synthesizable RTL, shared register-offset package, and standalone wrapper.
- `filelists`: ordered source lists used by the simulator flow.
- `sim`: Questa setup, build, run, and cleanup commands.
- `docs`: architecture notes and remaining work.

## Configuration flow

`tb_top` sets the APB, SPI, and interrupt VIFs on `uvm_test_top`. The base test gets them and sets them on the environment. The controller environment creates its own environment config and APB/SPI agent configs, then sets each agent config on the matching agent. Each agent passes its config to its driver and monitor.

The environment owns topology and agent configuration. VIFs travel as separate `config_db` resources: the test sets them on the environment, the environment sets them on each agent, and each agent sets them on its driver and monitor. Agent config objects carry policy such as active/passive mode, never interface handles. Tests own scenario settings and choose concrete values in `main_phase` before starting stimulus.

## SoC integration

Instantiate `spi_controller_core` in the SoC with the peripheral's address-map base:

```systemverilog
spi_controller_core #(.BASE_ADDR(32'h4000_0000)) u_spi (...);
```

It uses a 32-bit APB address and exposes separate `spi_*_i`, `spi_*_o`, and `spi_*_oe` signals. Connect these to the selected technology's pad cells. MISO output-enable is active only while the slave is selected. Testbench tops resolve these signals with external BFMs; the delivered RTL contains no tri-state wrapper. APB rejects unmapped, unaligned, and writes to read-only registers with `PSLVERR`. Divider writes during a transfer take effect on the next master transfer.

The checked-in `rtl/spi_controller_core.sv` and `rtl/spi_controller_reg_pkg.sv` are the default build sources. The register package defines offsets shared with verification. Slave mode currently requires each external SCLK half-period to span at least four APB clock cycles. `rst_n` asserts asynchronously; the SoC reset controller must provide a clean deassertion synchronized to `clk`. The legacy protected `.svp` copy is not in the default filelist; regenerate it from the `.sv` source before producing a protected release.

## Build

From `sim/`, the Makefile sources `py_set_up.sh` before each Questa command:

```sh
make compile
make run UVM_TESTNAME=spi_controller_base_test
make run_direct
```

`make clean` removes simulator libraries, logs, waveforms, and generated setup files.

## Current implementation status

The SoC-facing core and standalone pad wrapper compile with the UVM hierarchy. APB/SPI drivers, monitors, scoreboard behavior, and directed/random UVM sequences still need protocol behavior before this becomes a functional UVM regression environment. The standalone direct test remains under `tb/direct_test` and runs with `make run_direct` for RTL smoke checks.
