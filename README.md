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

The system boots into Dux Greeter, a Quickshell-based login screen running
on Niri, and starts Niri after authentication.

Screen locking is provided by Dux Shell's Quickshell lock screen. DMS locks
after 5 minutes and powers off monitors after 10 minutes on both AC and
battery, locks before suspend, and integrates with `loginctl`. Niri binds
`Mod+Alt+L` to the DMS lock screen.

## Layout

```text
flake.nix       Flake inputs and system entry point
nixos/          System-wide NixOS modules
home/           Home Manager modules
nixvim/         Neovim, plugins and keymaps
pkgs/           Locally packaged applications and plugins
```

The hardware module contains machine-specific settings, including filesystem
UUIDs and NVIDIA configuration, so this repository is intended for this host.

<img width="1919" height="1080" alt="image" src="https://github.com/user-attachments/assets/d731f8fe-cc0e-4e3a-a28e-0b8de0840c90" />
<img width="1916" height="1080" alt="image" src="https://github.com/user-attachments/assets/50b022f1-df4f-415b-807b-777c7616aea7" />

