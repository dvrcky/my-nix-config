# NixOS Configuration

The system configuration is split into small modules, with Home Manager used
for user-level programs and settings. The desktop session is based on Niri.

## Applying Changes

Format Nix files:

```sh
nix fmt
```

Check the flake without building:

```sh
nix flake check . --no-build
```

Apply the system configuration:

```sh
sudo nixos-rebuild switch --flake .#dvrcky
```

## Desktop

The Niri configuration is managed by Home Manager from
`home/programs/niri-config.kdl`. On the first switch, the existing
`~/.config/niri/config.kdl` is backed up because `home-manager` uses the
`backup` extension.

Screen locking uses Hyprlock and Hypridle. Hypridle is started as a user
service for `graphical-session.target`: it locks after 5 minutes and powers
off monitors after 10 minutes. Activity powers the monitors back on. Niri
binds `Mod+Alt+L` to Hyprlock.

## Layout

```text
flake.nix       Flake inputs and system entry point
nixos/          System-wide NixOS modules
home/           Home Manager modules
nixvim/         Neovim, plugins and keymaps
```

The hardware module contains machine-specific settings, including filesystem
UUIDs and NVIDIA configuration, so this repository is intended for this host.

<img width="1919" height="1080" alt="image" src="https://github.com/user-attachments/assets/d731f8fe-cc0e-4e3a-a28e-0b8de0840c90" />
<img width="1916" height="1080" alt="image" src="https://github.com/user-attachments/assets/50b022f1-df4f-415b-807b-777c7616aea7" />

