namespace device_spi_core;

import std;

fn spi_mode_ok(mode: i64) -> bool {
    return mode >= 0 && mode <= 3;
}
