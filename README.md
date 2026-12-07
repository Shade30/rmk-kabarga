# Kabarga RMK Config

This is a configuration repository for the Kabarga keyboard using the RMK firmware.

| Branch             | Keyboard                              |
| ------------------ | ------------------------------------- |
| `master`           | Kabarga (regular, 42 keys)            |
| `MINI`             | Kabarga Mini (36 keys)                |
| `MINI-for-a110test` | Kabarga Mini with the a110test keymap |

> ⚠️ The matrix pins match the **regular** Kabarga, the same as the `kabarga` branch of the
> [ZMK config](https://github.com/Shade30/zmk-kabarga). Kabarga CE has different row pins.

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

The default keymap is a port of the ZMK one: five layers, home row mods and combos.

| Layer | Name  | Activated by                           |
| ----- | ----- | -------------------------------------- |
| 0     | `DEF` | default                                |
| 1     | `LWR` | hold `Enter` or `Escape` (inner thumbs) |
| 2     | `RSE` | hold `Tab` or `Delete` (outer thumbs)  |
| 3     | `ADJ` | `LWR` + `RSE` thumbs together          |
| 4     | `WIN` | hold `A`, `;`, `Z` or `/`              |

The keymap can be changed on the fly in **Vial**.

## Vial Unlock Combo

To unlock layout editing in **Vial**, press the two outermost keys of the top left row simultaneously
(matrix positions `[0, 0]` and `[0, 5]`).

## Bluetooth Controls

Five Bluetooth profiles are available. The controls are on the `ADJ` layer:

- bottom left row, `Z`–`B` positions: switch to profile 0–4 (`BT0`–`BT4` / `User0`–`User4`)
- `Ctrl`/`` ` `` and `G` positions, or the `Z` + `X` positions combo: clear current profile bonding (`Clear BT` / `User7`)
- `W` position: toggle output mode between USB and Bluetooth (`Switch Output` / `User8`)

Holding a profile key for 5 seconds clears that profile and starts pairing.

> 💡 **In Vial GUI:** Bluetooth keycodes (`BT0`–`BT4`, `Next BT`, `Prev BT`, `Clear BT`, `Switch Output`) are
> accessible under the **User** keycode tab in Vial and can be freely assigned to any key or layer.

## Differences from the ZMK firmware

| ZMK                                             | RMK                                                                     |
| ----------------------------------------------- | ----------------------------------------------------------------------- |
| Combos are bound to key positions               | Combos are bound to key actions, so they are listed per layer           |
| Status LED animations (battery, profile, USB)   | LEDs show Num Lock, Caps Lock, Scroll Lock and charging / low battery   |
| `&check_bat`, `&soft_off`, `&ext_power EP_OFF`  | Not available, the keys are empty                                       |
| `&studio_unlock`                                | Replaced by the Vial unlock combo                                       |
| Mouse speed and acceleration tuning             | RMK defaults                                                            |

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
