# Molecule

Molecule is a small native desktop molecule viewer written in Objective-C with AppKit/Cocoa. It renders simple ball-and-stick models for a few built-in molecules and provides controls for rotation, magnification, labels, and automatic animation.

## Features

- Built-in Water, Aspirin, and Cyclohexane molecule definitions
- Ball-and-stick rendering with simple depth shading
- Euler X/Y/Z rotation sliders
- Magnification control
- Optional atom labels
- Start, stop, and reset controls for automatic rotation
- Generated macOS application icon

## Requirements

### macOS

- macOS with Xcode Command Line Tools installed
- `clang`
- `make`
- `python3`

Install the Xcode Command Line Tools if needed:

```sh
xcode-select --install
```

### GNUstep

The repository also includes a `GNUmakefile` path for GNUstep environments. Set `GNUSTEP_MAKEFILES` in your environment and build with GNUstep's make tooling.

## Build

Build the macOS app bundle:

```sh
make
```

This creates:

```text
build/Molecule.app
```

The build also generates `build/Molecule.icns` from the icon source in `tools/make_icon.m`.

## Run

Launch the app after building:

```sh
make run
```

Or open the app bundle directly:

```sh
open build/Molecule.app
```

## Clean

Remove generated build artifacts:

```sh
make clean
```

## Project Layout

```text
.
├── Makefile              # macOS build, app bundle, icon generation, run, clean
├── GNUmakefile           # GNUstep-aware build entry point
├── src/
│   └── main.m            # Application, UI, molecule data, and renderer
└── tools/
    ├── make_icon.m       # Generates PNG iconset images
    └── pngs_to_icns.py   # Packs the iconset into an .icns file
```

## Controls

- Use the molecule selector to switch between built-in molecules.
- Adjust `Euler X`, `Euler Y`, and `Euler Z` to rotate the model.
- Adjust `Magnify` to zoom in or out.
- Toggle `Labels` to show atom symbols.
- Use `Start` and `Stop` to control automatic rotation.
- Use `Reset` to restore the default view.

Keyboard shortcuts are available from the application menu:

- `Command-R`: Start
- `Command-.`: Stop
- `Command-0`: Reset
- `Command-Q`: Quit

