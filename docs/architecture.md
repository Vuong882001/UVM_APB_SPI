# Architecture and responsibilities

## Protocol VIP
A protocol VIP is reusable across DUTs. It owns transaction types, configuration, sequencer, driver, monitor, and protocol assertions/coverage. Monitors publish observed transactions and do not predict DUT behavior.

## Protocol environment wrapper
An `apb_env` or `spi_env` is a thin composition point for future protocol-level agents/checkers/coverage. A DUT needing only one agent may instantiate the agent directly.

## DUT environment
`spi_controller_env` composes APB and SPI agents and owns DUT-specific virtual sequences, reference model, scoreboard, and functional coverage. It must not contain low-level APB/SPI pin timing code.

## Configuration ownership
- VIP config: active/passive mode and protocol settings.
- Virtual interfaces: separate typed `config_db` resources passed down each component level.
- DUT env config: agent configs and optional component enables; it does not store VIF handles.
- Test config: scenario knobs and test-specific setup.
- DUT register programming: sequences or RAL, not hard-coded in drivers.

## Compile order
Compile interfaces before packages that reference them, then VIP packages, DUT environment package, tests, and HDL top. Keep include paths consistent with the simulator working directory.
