import std;
import device_spi from "..";

fn main() {
    let dev = device_spi::SpiDevice { cs_active: true, mode: 3 };
    let tx: u8[3] = [10, 20, 30];
    let r = device_spi::transfer_bytes(dev, tx[..], 3);
    assert(r.ok && r.bytes == 3 && r.checksum == 60);

    let mis = device_spi::transfer_bytes(dev, tx[..], 4);
    assert(!mis.ok && mis.rc == 2);
    assert(device_spi::spi_diagnostic(mis.rc) == "SPI TX/RX buffers must be non-empty and equal length");
    let off = device_spi::SpiDevice { cs_active: false, mode: 0 };
    let e1 = device_spi::transfer_bytes(off, tx[..], 3);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
