# RP2040-Doom Overlay Source (`software/`)

This directory contains the modified and added source files layered on top of upstream [kilograham/rp2040-doom](https://github.com/kilograham/rp2040-doom) (`rp2` branch, commit [`29a453c980918a03e40fc8b69b024e7a3bdb5dc2`](https://github.com/kilograham/rp2040-doom/commit/29a453c980918a03e40fc8b69b024e7a3bdb5dc2)). All custom edits inside upstream files are annotated with `//dahai`.

For step-by-step build instructions, see the root [README.md](../README.md#build-from-source).

---

## 📂 Overlay Structure

Only files modified from or added to upstream `kilograham/rp2040-doom` are tracked here:

```text
software/
├── CMakeLists.txt             (Top-level CMake configuration)
├── prebuilt_tools.cmake       (Optional prebuilt pioasm/elf2uf2 override)
└── src/
    ├── CMakeLists.txt
    ├── i_main.c
    ├── i_video.h
    ├── m_controls.c
    └── pico/
        ├── CMakeLists.txt
        ├── i_input.c
        ├── i_picosound.c
        ├── i_video.c
        ├── magc.h             (Hardware display & keypad definitions)
        ├── piconet.c
        └── video_doom.pio
```

---

## 📝 File-by-File Modification Summary（源碼差異對照表）

| Overlay File (`software/`) | Upstream File (`kilograham/rp2040-doom`) | Summary of Changes |
| :--- | :--- | :--- |
| `software/CMakeLists.txt` | `CMakeLists.txt` | Sets `cmake_minimum_required(VERSION 3.12)` and includes `prebuilt_tools.cmake`. |
| `software/prebuilt_tools.cmake` | *(New file)* | Optional CMake override (`-DPREBUILT_PIOASM`, `-DPREBUILT_ELF2UF2`) for environments that use prebuilt host tools. |
| `software/src/CMakeLists.txt` | `src/CMakeLists.txt` | Remaps I2C pins from 18/19 to **14/15**, disables UART/USB output, and adjusts WAD flash address. |
| `software/src/i_main.c` | `src/i_main.c` | Removes RP2350 QMI init, adds boot `sleep_ms(500)`, and sets core voltage to 1.30V. |
| `software/src/i_video.h` | `src/i_video.h` | Adds `#ifdef ILI9341` and `#ifdef ST7789` support with fixed 320×200 resolution. |
| `software/src/m_controls.c` | `src/m_controls.c` | Binds `key_nextweapon` to `'+'`. |
| `software/src/pico/CMakeLists.txt` | `src/pico/CMakeLists.txt` | Adds `magc.h` and `LCD_CONTROLLER` build configuration. |
| `software/src/pico/i_input.c` | `src/pico/i_input.c` | Rewrites button/GPIO polling for the MAGC handheld keypad. |
| `software/src/pico/i_picosound.c` | `src/pico/i_picosound.c` | Major rewrite (~400 lines) implementing **2× oversampling** and **8-bit PWM** audio output. |
| `software/src/pico/i_video.c` | `src/pico/i_video.c` | Adds SPI LCD initialization (`ili9341_*`, `st7789_*`) and `LED_PIN` control. |
| `software/src/pico/magc.h` | *(New file)* | Centralizes ILI9341/ST7789 DCS register sequences, resolution constants, and handheld key mappings. |
| `software/src/pico/piconet.c` | `src/pico/piconet.c` | Updates hardware timer interrupt initialization. |
| `software/src/pico/video_doom.pio` | `src/pico/video_doom.pio` | Comments out original scanvideo PIO scanline instructions. |

---

## 🚀 核心修改摘要

1. **視覺介面硬體替換（Video / LCD）**：透過 `magc.h` 與 `i_video.c` 取代原本 scanvideo 輸出，支援 **ILI9341** 與 **ST7789** SPI 面板（320×200）。
2. **音訊輸出系統升級（Audio / PWM）**：大幅改寫 `i_picosound.c`，實作 **2× Oversampling** 與 **8-bit PWM** 音訊輸出。
3. **掌機硬體輸入對應（Controls / Input）**：修改 `i_input.c`、`m_controls.c` 與 `magc.h`，對應 MAGC 掌機按鍵與腳位。
4. **開機穩定性與建置相容性（Core / Build）**：調整開機延遲與核心電壓（1.30V），並透過可選的 `prebuilt_tools.cmake` 改善跨平台編譯相容性。