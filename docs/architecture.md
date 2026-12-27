# Architecture and responsibilities

## Protocol VIP
A protocol VIP is reusable across DUTs. It owns transaction types, configuration policy, sequencer, driver, monitor, and protocol assertions/coverage. Virtual interface handles travel separately from config objects. Monitors publish observed transactions and do not predict DUT behavior.

## Protocol environment wrapper
An `apb_env` or `spi_env` is a thin composition point for future protocol-level agents/checkers/coverage. A DUT needing only one agent may instantiate the agent directly.

## DUT environment
`spi_controller_env` composes APB and SPI agents and owns DUT-specific virtual sequences, reference model, scoreboard, and functional coverage. It gets each VIF separately, creates agent config objects, and sets both resources to each agent. It must not contain low-level APB/SPI pin timing code.

## SoC boundary
`spi_controller_core` has no tri-state ports. It exposes SPI input, output, and output-enable signals so a SoC wrapper can connect technology pad cells. MISO output-enable is asserted only while the slave is selected. The verification tops own testbench-side pad resolution for external BFMs. APB uses full 32-bit PADDR, rejects unmapped or unaligned accesses with PSLVERR, and has a configurable `BASE_ADDR`. Slave mode samples external SCLK in the APB clock domain and requires at least four APB clocks per SCLK half-period. The core has asynchronous reset assertion; the SoC reset controller must synchronize deassertion to `clk`.

## Configuration ownership
- VIP config: active/passive mode and protocol settings.
- Virtual interfaces: separate typed `config_db` resources passed down each component level.
- DUT env config: agent configs and optional component enables; it does not store VIF handles.
- Test config: scenario knobs and test-specific setup.
- DUT register programming: sequences or RAL, not hard-coded in drivers.

## Compile order
Compile interfaces and the shared register-offset package before packages and modules that reference them, then VIP packages, the DUT environment, tests, and HDL top. Keep include paths consistent with the simulator working directory.
