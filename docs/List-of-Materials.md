## PCB Setup
If you want a easy way to build without messing with wires and solder bridges, We design a custom PCB to fit every compoment. You can check/order one [**HERE: Gameboy Printer Emulator - ESP32 PCB**](../NeoGB_Printer_PCB)

If you choose this option, you can find a `config.h` already configured to this, inside the `config.h presets/ESP32 Devkit 38pins` folder. The same preset works for the Micro-USB and the USB-C version of the board.

To close the PCB build in a case, see [3D Printed Case](3D-Printed-Case.md).

## Mandatory Components
| Piece | Where to buy | Notes |
| --- | --- | --- |
| ESP 32 Dev Board | [AliExpress](https://pt.aliexpress.com/item/1005012002673742.html) | If you plan to use the PCB, you must get a 38pins version. The Micro-USB and the USB-C versions both work, see [ESP32 board: Micro-USB or USB-C](Hardware-Setup.md#esp32-board-micro-usb-or-usb-c) |
| Bidirectional Level Shifter | [AliExpress](https://pt.aliexpress.com/item/1005006139041941.html) | |
| SD Card Reader | [AliExpress](https://pt.aliexpress.com/item/1005011995390525.html) | |
| Push Button | [AliExpress](https://pt.aliexpress.com/item/1005005281315860.html) | Attach a 5k or 10k resistor to the GND to act as a Pull Down |
| 5k or 10k resistor | [AliExpress](https://pt.aliexpress.com/item/1005009355640807.html) | |
| GameBoy Link Cable | [AliExpress](https://www.aliexpress.com/item/1005002372396565.html) | |

## Optional Components
| Piece | Where to buy | Notes |
| --- | --- | --- |
| GameBoy Link Cable Breakout Board | [OSH Park](https://oshpark.com/shared_projects/srSgm3Yj) | This prevent you from cutting the Link Cable in half |
| GameBoy Advance Link Port | [AliExpress](https://www.aliexpress.com/item/32815359689.html) | In case if you don't want the Breakout board |
| RGB LED | [AliExpress](https://www.aliexpress.com/item/1005002535018824.html) | You can use both LEDs (RGB and single color), or just one of then |
| LED | [AliExpress](https://www.aliexpress.com/item/1936218827.html) | You can use both LEDs (RGB and single color), or just one of then |
| 220 or 500 Ohm Resistor | [AliExpress](https://pt.aliexpress.com/item/1005009355640807.html) | Connect one to each positive leg of the LED  |
| 128x32 OLED Display | [AliExpress](https://pt.aliexpress.com/item/1005012197972258.html) | |
| 3D printed case | Print it yourself | Snap-fit case for the NeoGB PCB, Micro-USB and USB-C versions. See [3D Printed Case](3D-Printed-Case.md) |
