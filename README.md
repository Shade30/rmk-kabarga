# Kabarga Mini RMK Config

This is a configuration repository for the Kabarga Mini keyboard using the RMK firmware.

| Branch             | Keyboard                              |
| ------------------ | ------------------------------------- |
| `master`           | Kabarga (regular, 42 keys)            |
| `MINI`             | Kabarga Mini (36 keys)                |
| `MINI-for-a110test` | Kabarga Mini with the a110test keymap |

> ⚠️ This branch is for **Kabarga Mini** with the a110test keymap. The matrix pins are the same as in the `kabarga_MINI` branch of the
> [ZMK config](https://github.com/Shade30/zmk-kabarga).

## Building

The firmware is pinned to RMK 0.9.

Locally, with Docker only:

```shell
./build.sh
```

The result is placed into `firmware/` (`*.uf2` for the bootloader drive, `*.hex`). The first run builds
the toolchain image and downloads dependencies, later runs reuse them.

On GitHub the firmware is built by the `Build RMK firmware` workflow on every push.

## Keymap

The keymap comes from [a110test/rmk-kabarga](https://github.com/a110test/rmk-kabarga), on top of the
hardware settings of the `MINI` branch.

| Layer | Name     | Activated by               |
| ----- | -------- | -------------------------- |
| 0     | `Base`   | default                    |
| 1     | `Fn`     | hold the middle left thumb |
| 2     | `Layer2` | hold the inner right thumb |
| 3     | `Layer3` | empty, for Vial            |

Thumb keys, left to right: `LGui`, `MO(1)`, `LCtrl` and `MO(2)`, `Space`, `RAlt`.

The keymap can be changed on the fly in **Vial**. Vial is always unlocked (`insecure = true`).

## Bluetooth Controls

Five Bluetooth profiles are available. The controls are on the `Fn` layer:

- `W`, `E`, `R` positions: switch to profile 0–2 (`BT0`–`BT2` / `User0`–`User2`)
- `T` position: clear current profile bonding (`Clear BT` / `User7`)
- `S` position: toggle output mode between USB and Bluetooth (`Switch Output` / `User8`)

Holding a profile key for 5 seconds clears that profile and starts pairing.

> 💡 **In Vial GUI:** Bluetooth keycodes (`BT0`–`BT4`, `Next BT`, `Prev BT`, `Clear BT`, `Switch Output`) are
> accessible under the **User** keycode tab in Vial and can be freely assigned to any key or layer.

## Links

- [Official RMK Documentation](https://rmk.rs/)  
- [Kabarga Hardware Repository](https://github.com/aroum/kabarga)  
- [ZMK Firmware Config](https://github.com/aroum/zmk-kabarga)  

## Feature Support Table

| Feature             | Status |
| ------------------- | ------ |
| USB                 | ✅      |
| Bluetooth           | ✅      |
| Vial over USB       | ✅      |
| Vial over Bluetooth | ✅      |
| LED Indication      | ✅      |
| RGB                 | ❌      |

| LED # | Pin   | Function    |
| ----- | ----- | ----------- |
| 0     | P1_13 | Charge      |
| 1     | P1_11 | Num Lock    |
| 2     | P0_10 | Caps Lock   |
| 3     | P0_09 | Scroll Lock |

## Acknowledgements

Special thanks to everyone who helped with this config:

- [HaoboGu](https://github.com/HaoboGu)  
- [stickpro](https://github.com/stickpro)  
- [FT256](https://github.com/FT256)  
