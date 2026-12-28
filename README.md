# STM32 ST-LINK Tool

A lightweight Windows batch utility for STM32 microcontrollers using the ST-LINK Utility command-line interface.

## Overview

STM32 ST-LINK Tool provides a simple menu-based interface to perform common STM32 programming and debugging operations without manually entering command-line instructions.

The tool is designed to make working with ST-LINK easier and faster.

## Build and Firmware Upload

One of the main advantages of this tool is its simplified firmware selection process.

In the official ST-LINK Utility software, users may need to manually browse and select the firmware file again after each new build.

This tool simplifies that workflow by providing an easier way to select and upload the newly generated firmware file.

### Benefits

- No need to repeatedly navigate through folders in the official software.
- Easier selection of updated HEX or BIN files after each build.
- Faster and more convenient firmware programming.
- Simple menu-based interface.
- Reduced repetitive manual operations.

The tool uses the ST-LINK command-line interface (CLI) to perform programming operations.

## Features

- Detect connected STM32 microcontrollers.
- Select HEX and BIN firmware files.
- Program STM32 flash memory.
- Erase microcontroller flash memory.
- Verify programmed firmware.
- Reset the target microcontroller.
- Execute firmware from flash memory.
- Access useful ST-LINK command-line operations.

## Installation and Configuration

Before running the tool, you must configure the ST-LINK Utility executable path.

1. Download `STM32_STLINK_TOOL.bat`.
2. Change the file extension from `.bat` to `.txt`.
3. Open the file using Notepad.
4. Find the following line:

   set "CLI=C:\Program Files (x86)\STMicroelectronics\STM32 ST-LINK Utility\ST-LINK Utility\ST-LINK_CLI.exe"
   
6. Replace the existing path with the actual location of `ST-LINK_CLI.exe` on your computer.

   For example:

   set "CLI=D:\ST-LINK Utility\ST-LINK_CLI.exe"

7. Save the file.
8. Change the extension back from `.txt` to `.bat`.
9. Connect your ST-LINK programmer to the STM32 board.
10. Run the BAT file.

**Important:**
- Only modify the path inside the quotation marks.
- Make sure the path points directly to `ST-LINK_CLI.exe`.
- Do not remove the quotation marks.
- STM32 ST-LINK Utility must be installed on your computer.

## Requirements

- Windows operating system.
- STM32 ST-LINK Utility.
- ST-LINK programmer (V2 or compatible).
- STM32 microcontroller.
- USB connection to the target device.

## Compatibility

Designed for Windows systems with STM32 ST-LINK Utility CLI support.

## Disclaimer

This is an independent community project and is not affiliated with, endorsed by, or officially supported by STMicroelectronics.

Use this tool at your own risk. Always verify your firmware and target device before performing flash operations.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Author

**Sajjad Talebi**

Contributions, suggestions, and bug reports are welcome.

## Screenshots

### Main Menu

![Main Menu](images/main-menu.jpg)

### Programming

![Programming](images/test.jpg)
