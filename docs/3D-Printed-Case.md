# 3D Printed Case

A compact two-part case for a NeoGB Printer built on the [NeoGB PCB](../NeoGB_Printer_PCB). The lid snaps onto the tray, so you need no screws. The OLED, the button and the LED stay visible through the lid. The AGB link port, the USB port and the SD card slot stay open.

| Micro-USB | USB-C |
| --- | --- |
| ![Micro-USB case, front](../NeoGB_Case/Micro-USB/preview_front.png) | ![USB-C case, front](../NeoGB_Case/USB-C/preview_front.png) |
| ![Micro-USB case, back](../NeoGB_Case/Micro-USB/preview_back.png) | ![USB-C case, back](../NeoGB_Case/USB-C/preview_back.png) |
| ![Micro-USB case, open](../NeoGB_Case/Micro-USB/preview_exploded.png) | ![USB-C case, open](../NeoGB_Case/USB-C/preview_exploded.png) |

## Which version to print
The 38-pin ESP32 DevKit is sold with a Micro-USB port or with a USB-C port. The two boards have the same size and the same pinout. Only the port is different. Print the version for your port:

| Folder | ESP32 board | Outside size (W x D x H) |
| --- | --- | --- |
| [`NeoGB_Case/Micro-USB`](../NeoGB_Case/Micro-USB) | ESP32 DevKit 38 pins, Micro-USB | 56.3 x 67.6 x 32.4 mm |
| [`NeoGB_Case/USB-C`](../NeoGB_Case/USB-C) | ESP32 DevKit 38 pins, USB-C | 56.3 x 68.6 x 32.4 mm |

The USB-C case is 1 mm deeper because the USB-C port sticks out further past the ESP32 board. The USB-C opening is never smaller than the USB-C receptacle standard (8.94 x 3.26 mm), and a recess on the outside of the back wall lets the cable plug go in fully.

## What the case fits
The model was measured on a real build with a caliper and checked on test prints. It expects this build:

* NeoGB PCB (51.5 x 57.2 mm).
* ESP32 DevKit with 38 pins, in female headers.
* 0.91" OLED, 128x32, I2C.
* Tactile push button and a 5 mm LED next to the OLED.
* AGB link port at the front edge of the PCB.
* SD card module on the bottom side of the PCB, on long pins. The module underside is 7.5 mm below the PCB underside, and its pins stick out 1.7 mm below the module.
* No battery.

The AGB port is at the front. The USB port and the SD card slot are at the back. A notch under the SD slot lets you take the card out with a finger.

If your build is different (for example, the SD module sits on short pins), change the values in `neogb_case.scad` and export the STL files again. See [Changing the model](#changing-the-model).

## Files
Each folder has the same set of files:

| File | What it is |
| --- | --- |
| `neogb_case.scad` | OpenSCAD source. All measured values are at the top of the file. |
| `neogb_case_tray.stl` | Bottom part, ready to print. |
| `neogb_case_lid.stl` | Lid, already turned upside down for printing. |
| `neogb_case_micro_usb.3mf` / `neogb_case_usb_c.3mf` | Bambu Studio project. The tray and the lid are on two plates, with the print settings below. |
| `preview_front.png`, `preview_back.png`, `preview_exploded.png` | The images on this page. |

## Material
Use **PETG**. The snap hooks bend each time you open the case. PETG bends and comes back. PLA is more brittle and the hooks can break after a few openings. PETG also does not go soft near a warm ESP32 or in a hot car.

PLA is good enough for a test fit. ABS and ASA also work, but they need an enclosed printer.

## Print settings
The 3MF projects use these settings (Bambu Lab P1S, 0.4 mm nozzle, Generic PETG). Use the same values in other slicers (PrusaSlicer, OrcaSlicer, Cura).

| Setting | Value |
| --- | --- |
| Layer height | 0.16 mm |
| Walls | 4 |
| Top / bottom layers | 6 / 4 |
| Infill | 25 %, gyroid |
| Nozzle temperature | 255 °C |
| Bed temperature | 70 °C, textured PEI plate |
| Supports | Tree (auto), Tree Hybrid style, on build plate only |
| Support top Z distance | 0.24 mm |
| Top interface layers | 3 |
| Interface spacing | 0 (solid interface) |
| Interface pattern | Rectilinear Interlaced |
| Support ironing | On |

**Lid.** The lid prints upside down, with the top of the ESP32 part on the bed. The lower top under the OLED then hangs in the air and needs supports. The settings above give it a solid, ironed support interface with a 0.24 mm gap. This keeps that surface smooth and lets the supports come off cleanly. If the supports are hard to remove, increase the top Z distance to 0.28-0.30 mm.

**Tray.** The tray prints the right way up. Its openings are short bridges, so it needs almost no supports. With "on build plate only" the slicer does not put supports inside the tray.

## Assembly
1. Flash the firmware and prepare the SD card first (see [Software Setup](Software-Setup.md)).
2. Put the assembled PCB into the tray. The AGB port goes to the front, and the USB port and the SD slot go to the back.
3. Put the lid on. The pins under the lid go into the PCB mounting holes. Push the lid down until the snap hooks click into the windows in the tray sides.
4. To open the case, push the hooks in through the side windows and lift the lid.

## Changing the model
You need [OpenSCAD](https://openscad.org/) 2024 or later. Open `neogb_case.scad`, change the values at the top, and export each part:

```sh
openscad -o neogb_case_tray.stl -D 'part="tray"' neogb_case.scad
openscad -o neogb_case_lid.stl  -D 'part="lid"'  neogb_case.scad
```

Set `part = "assembly";` to see the open case with a simple model of the PCB, the ESP32 and the other parts. Set `part = "closed";` to see it closed.

The values that you most likely need to change:

| Value | What it is |
| --- | --- |
| `sd_depth`, `sd_pins` | How far the SD module sits below the PCB, and how far its pins stick out. |
| `sd_slot_z` | Height of the SD card opening below the PCB. |
| `usb_x`, `usb_z12` | Position and height of the ESP32 USB port. |
| `oled_h`, `btn_h`, `led_h` | Heights of the OLED glass, the button and the LED above the PCB. |
| `esp_max` | The highest point of the ESP32 above the PCB. |
| `fit`, `port_g` | Clearances: between the lid and the tray, and around the port openings. |
