# ASCII Analog Clock

An analog clock with ASCII graphics for Linux terminals, written in Ada.

<p align="center">
  <img src="https://img.shields.io/badge/Ada-2012-blue.svg" alt="Ada 2012">
  <img src="https://img.shields.io/badge/license-MIT-green.svg" alt="MIT License">
</p>


![ASCII Clock Animation](ascii_ur.gif)

## Features

- Real-time analog clock display using ASCII characters
- Three hands showing hours, minutes, and seconds
- Clock face with hour markers ('o') and minute dots ('.')
- Automatic timezone detection using system local time

## Clock Symbols

- `o` - Hour markers (12, 3, 6, 9 positions)
- `.` - Minute markers
- `H` - Hour hand (short)
- `M` - Minute hand (medium)
- `S` - Second hand (long)
- `+` - Center point

## Requirements

- Ada compiler (GNAT)
- Linux terminal

## Usage

Compile and run the program:

   ```bash
   gnatmake clock.adb
    ./clock
   ```





The clock will display and update every second. Press `Ctrl+C` to exit.

Just for fun, not intended for any serious use. 



