# SPI Controller UVM Verification

The repository separates reusable protocol VIP from the SPI-controller integration environment and test scenarios.

## Layout

- `vip/apb`: reusable APB interface and agent.
- `vip/spi`: reusable SPI interface and agent for the resolved SPI bus.
- `env/spi_controller`: DUT-specific environment, virtual sequencer, and scoreboard.
- `tests/spi_controller`: test configuration and test classes.
- `tb`: HDL top and DUT-side interrupt interface.
- `rtl`: checked-in DUT source.
- `filelists`: ordered source lists used by the simulator flow.
- `sim`: Questa setup, build, run, and cleanup commands.
- `docs`: architecture notes and remaining work.

## Configuration flow

`tb_top` sets the APB, SPI, and interrupt VIFs on `uvm_test_top`. The base test gets them and sets them on the environment. The controller environment creates its own environment config and APB/SPI agent configs, then sets each agent config on the matching agent. Each agent passes its config to its driver and monitor.

The environment owns topology and agent configuration. VIFs travel as separate `config_db` resources: the test sets them on the environment, the environment sets them on each agent, and each agent sets them on its driver and monitor. Agent config objects carry policy such as active/passive mode, never interface handles. Tests own scenario settings and choose concrete values in `main_phase` before starting stimulus.

## Build

From `sim/`, source the Questa setup script and compile or run:

```sh
source ./py_set_up.sh
make compile
make run UVM_TESTNAME=spi_controller_base_test
make run_direct
```

`make clean` removes simulator libraries, logs, waveforms, and generated setup files.

## Current implementation status

The hierarchy and package/filelist structure compile as a UVM skeleton. APB/SPI drivers, monitors, scoreboard behavior, and directed/random sequences still need protocol behavior before this becomes a functional regression environment. The standalone direct test remains under `tb/direct_test` and runs with `make run_direct` for RTL smoke checks.
