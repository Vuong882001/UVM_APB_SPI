# UVM APB/SPI Verification Framework

This branch introduces a scalable framework layout while preserving the original project files during migration.

## Layering

- `vip/apb`, `vip/spi`: protocol VIPs (interface, transaction, sequencer, driver, monitor, agent, optional protocol environment).
- `env/spi_controller`: DUT-specific integration environment (agents, virtual sequencer, scoreboard, reference model, coverage).
- `tests/spi_controller`: test configuration and testcases.
- `tb`: HDL top and top-level package.
- `dut`: DUT sources.
- `filelists`: simulator-independent source ordering.
- `sim`: simulator-specific launch scripts and outputs.
- `docs`: architecture and migration notes.

## Design rules

1. Keep protocol behavior in the corresponding VIP; keep DUT expectations in the DUT environment.
2. Keep monitors passive. Publish observed transactions through analysis ports.
3. Put stimulus intent in sequence items/sequences, not in drivers.
4. Keep configuration explicit and validate required virtual interfaces before build.
5. Add abstractions only when at least two consumers share real behavior.
6. Avoid compiling both legacy and new copies of the same class/package.

## Migration status

The current legacy tree is intentionally retained. New files are compile-oriented skeletons and are not yet wired into the existing simulator filelists. Migrate one layer at a time, then remove legacy duplicates after a clean compile/regression.

## Suggested next steps

1. Move/rename existing interfaces into the VIP folders and update package imports.
2. Implement APB transaction, sequencer, driver, and monitor.
3. Implement SPI transaction, sequencer, driver, and monitor.
4. Integrate both VIPs in `spi_controller_env`.
5. Add scoreboard/reference model and functional coverage.
6. Add directed smoke tests, then constrained-random tests.
