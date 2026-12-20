import std;
import device_spi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tx: u8[3] = [1, 2, 3];
    for cs in 0..2 {
        for mode in 0..5 {
            for rxc in 2..5 {
                let dev = device_spi::SpiDevice { cs_active: cs == 1, mode: mode };
                let exp = cs == 1 && mode <= 3 && rxc == 3;
                let r = device_spi::transfer_bytes(dev, tx[..], rxc);
                let post = if exp { r.rc == 0 && r.bytes == 3 && r.checksum == 6 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
