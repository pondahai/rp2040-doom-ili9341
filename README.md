# rp2040-doom-ili9341

Doom port for the **MAGC** RP2040 handheld game console with an **ILI9341 / ST7789 SPI LCD** display, adapted from [kilograham/rp2040-doom](https://github.com/kilograham/rp2040-doom).

> 👉 **To flash directly**, download the bundled `DOOM.uf2` from [Releases](../../releases/tag/retro-loader-v1) (firmware + WAD map data combined into a single UF2 file) — see [uf2/README.md](uf2/README.md).
> 👉 **要直接燒錄遊玩**，請至 [Releases](../../releases/tag/retro-loader-v1) 下載合併版 `DOOM.uf2`（韌體與地圖檔已包成同一份，拖一次即可遊玩），說明見 [uf2/README.md](uf2/README.md)。

![Demo](IMG_2515_MOV.gif)

## Key Modifications

Thanks to [kilograham/rp2040-doom](https://github.com/kilograham/rp2040-doom) for the heavy lifting of porting Chocolate Doom to the RP2040. This repository provides the hardware design ([hardaware/](hardaware/)) and source overlay ([software/](software/)) with modifications marked by `//dahai`:

1. **SPI LCD Video Output**: Replaces `scanvideo` output with direct SPI framebuffer rendering for **ILI9341** and **ST7789** displays (320×200).
2. **Upgraded PWM Audio**: Rewrites `i_picosound.c` with 2× oversampling and 8-bit PWM output.
3. **Custom Handheld Input & Pinout**: Maps custom GPIO / I2C buttons for the MAGC handheld console and disables unused/conflicting peripherals.
4. **Single-File UF2 Packaging**: Supports bundling firmware and WAD data into a single flashable `DOOM.uf2`.

See [software/readme.md](software/readme.md) for the complete file-by-file modification breakdown, and [hardaware/](hardaware/) for schematics and IO pinout tables.

## Build from Source

Because `software/` contains the modified overlay files on top of upstream `kilograham/rp2040-doom`, you can reproduce the complete source tree by pinning the upstream `rp2` branch commit:

```bash
# 1. Clone upstream rp2040-doom at the pinned commit
git clone https://github.com/kilograham/rp2040-doom.git
cd rp2040-doom
git checkout 29a453c980918a03e40fc8b69b024e7a3bdb5dc2
git submodule update --init

# 2. Apply the overlay from this repository (adjust path to your clone of rp2040-doom-ili9341)
cp -r ../rp2040-doom-ili9341/software/* .

# 3. Configure and build with Pico SDK & Pico Extras
mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=MinSizeRel \
      -DPICO_SDK_PATH=/path/to/pico-sdk \
      -DPICO_EXTRAS_PATH=/path/to/pico-extras \
      ..
make -j
```

> **Windows note**: If your environment cannot compile `pioasm` or `elf2uf2` from source, pass prebuilt executables via `-DPREBUILT_PIOASM=/path/to/pioasm.exe -DPREBUILT_ELF2UF2=/path/to/elf2uf2.exe`.

## 專案簡介（中文）

這是一個專為 **MAGC** 掌機設計的 RP2040 DOOM 移植專案（硬體設計請參考 [hardaware/](hardaware/)），改編自 [kilograham/rp2040-doom](https://github.com/kilograham/rp2040-doom)（`rp2` 分支 commit `29a453c`）。

感謝 kilograham 完成絕大部分將 Doom 移植到 RP2040 的核心工作。本專案的 `software/` 目錄收錄針對 ILI9341 / ST7789 SPI LCD 螢幕、2× 超取樣 PWM 音效與 MAGC 掌機按鍵的客製化修改（修改處皆標記 `//dahai`），詳細差異清單請見 [software/readme.md](software/readme.md)。

## Gallery

![](IMG_2682.jpg)
![](IMG_2690.jpg)
![](IMG_2698.jpg)
![](IMG_2708.jpg)

## License

This project is licensed under the **GNU General Public License v2.0 (GPL-2.0)** — see [LICENSE](LICENSE), consistent with upstream [kilograham/rp2040-doom](https://github.com/kilograham/rp2040-doom) and Chocolate Doom.