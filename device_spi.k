namespace device_spi;

import std;
import .internal.device_spi_core;

struct SpiDevice {
    cs_active: bool = true,
    mode:      i64  = 0,
}

struct SpiTransfer {
    ok:       bool = false,
    rc:       i64  = 0,
    bytes:    i64  = 0,
    checksum: i64  = 0,
}

inline fn spi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "SPI chip-select inactive or invalid SPI mode"; }
    return "SPI TX/RX buffers must be non-empty and equal length";
}

inline fn transfer_bytes(dev: const SpiDevice&, tx: const u8[:], rx_cap: i64) -> SpiTransfer {
    if !dev.cs_active || !device_spi_core::spi_mode_ok(dev.mode) {
        return SpiTransfer { ok: false, rc: 1, .. };
    }
    if tx.len == 0 || tx.len != rx_cap {
        return SpiTransfer { ok: false, rc: 2, .. };
    }
    var sum: i64 = 0;
    for i in 0..tx.len {
        let b: i64 = tx[i];
        sum += b;
    }
    return SpiTransfer { ok: true, rc: 0, bytes: tx.len, checksum: sum };
}
