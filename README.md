# honklet

Desktop goose for wayland!

## Installation

### NixOS via Flakes
Add the input to your flake.nix:
```nix
honklet = {
      url = "github:hannahfluch/honklet";
      inputs.nixpkgs.follows = "nixpkgs"; # optional
};
```

The package can then be accessed using:
```nix
honklet.packages.${system}.default
```

## IPC
honklet exposes an IPC interface via Quickshell, allowing you to control the goose from any script or keybind:
```bash
qs ipc call goose toggle   # show/hide the goose
qs ipc call goose display
qs ipc call goose hide
qs ipc call goose death    # slump with X eyes, fade out, then hide
qs ipc call goose hatch  # hatch from an egg after death or hide
```

The goose hatches automatically on startup. Use `display` to revive the goose instantly or cancel either animation. `hide` and `toggle` still work immediately.

## Status
This project is under active development. Currently only the default wander state is supported.

## Todo
- cursor catching
- remaining features ...
- ~~fix issue where goose disappears when laptop lid is closed~~

## Acknowledgements
This project is based on [Desktop Goose](https://samperson.itch.io/desktop-goose) by [@samnchiet](http://twitter.com/samnchiet).
