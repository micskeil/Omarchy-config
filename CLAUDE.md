# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a personal Linux configuration directory (`~/.config`) for an Arch Linux system running Hyprland (Wayland compositor) with the Omarchy desktop environment. The configurations are primarily written in TOML, Lua, and custom `.conf` formats.

## Architecture

### Omarchy Integration

This setup uses **Omarchy**, a curated Hyprland-based desktop environment that provides defaults and themes:

- **Defaults location**: `~/.local/share/omarchy/default/` - Contains base configurations (DO NOT edit directly)
- **User overrides**: Files in `~/.config/hypr/` and `~/.config/omarchy/` override Omarchy defaults
- **Theme system**: Active theme is symlinked at `~/.config/omarchy/current/theme/`
- **Commands**: Use `omarchy-*` prefixed commands (e.g., `omarchy-cmd-screenshot`, `omarchy-menu`)

### Hyprland Configuration Structure

The Hyprland config (`hypr/hyprland.conf`) follows a layered sourcing approach:

1. Sources Omarchy defaults first (autostart, bindings, envs, looknfeel, input, windows)
2. Sources current theme configuration
3. Sources user-specific overrides from `~/.config/hypr/`:
   - `monitors.conf` - Monitor setup and scaling
   - `input.conf` - Keyboard, mouse, touchpad settings
   - `bindings.conf` - Application keybindings (SUPER + combinations)
   - `looknfeel.conf` - Visual appearance overrides
   - `autostart.conf` - Startup applications and services
   - `plugin-split-monitor-workspaces.conf` - Multi-monitor workspace management
   - `popup-windows.conf` - Window rules for popups

**Key conventions**:
- Use `bindd` for descriptive keybindings that show in overlays
- Use `uwsm-app --` prefix for launching GUI applications
- Use `omarchy-launch-or-focus` to focus existing windows or launch apps
- Use `omarchy-launch-webapp` for web applications in dedicated windows

### Neovim Configuration

Based on **LazyVim**, a preconfigured Neovim distribution:

- **Entry point**: `nvim/init.lua` bootstraps LazyVim
- **Plugin management**: Uses lazy.nvim plugin manager
- **Structure**:
  - `lua/config/` - Core configuration (autocmds, keymaps, options)
  - `lua/plugins/` - Custom plugin specifications and overrides
  - `plugin/after/` - Post-load configurations
- **Theme integration**: `plugins/theme.lua` is a symlink to Omarchy's current theme

### Application Launcher (Walker)

Configured in `walker/config.toml`:
- **Prefix system** for quick access:
  - `/` - Provider list
  - `.` - Files
  - `:` - Symbols
  - `=` - Calculator
  - `@` - Web search
  - `$` - Clipboard
- Theme location: `~/.local/share/omarchy/default/walker/themes/`

## Common Workflows

### Modifying Hyprland Keybindings

Edit `~/.config/hypr/bindings.conf`. Use format:
```
bindd = <modifiers>, <key>, <description>, exec, <command>
```

To unbind Omarchy defaults before overriding:
```
unbind = <modifiers>, <key>
```

### Monitor Configuration

Edit `~/.config/hypr/monitors.conf`:
```
monitor = <port>, <resolution>@<refresh>, <x>x<y>, <scale>
```

List available monitors: `hyprctl monitors`

### Adding Startup Applications

Add to `~/.config/hypr/autostart.conf`:
```
exec-once = uwsm-app -- <application>
```

### Neovim Plugin Management

1. Add plugin specs in `nvim/lua/plugins/` directory
2. LazyVim will auto-load files from this directory
3. Check plugin updates are enabled in `lazy.lua` config

### Development Tools

- **Runtime management**: mise (configured in `mise/config.toml`)
  - Currently manages: Node.js 25.2.1
- **Shell prompt**: Starship (configured in `starship.toml`)
- **Terminal**: Multiple options configured (Alacritty, Kitty, Ghostty)

## Environment Information

- **OS**: Arch Linux
- **Display protocol**: Wayland
- **Compositor**: Hyprland
- **Desktop environment**: Omarchy
- **Terminal emulators**: Alacritty, Kitty, Ghostty
- **Editor**: Neovim with LazyVim
- **Shell prompt**: Starship
- **Application launcher**: Walker
- **Status bar**: Waybar
- **Notification daemon**: Mako
- **Version control UI**: Lazygit

## File Organization

Configuration files follow application-specific conventions:
- TOML: Alacritty, Walker, Mise, Starship, SwayOSD
- Lua: Neovim configuration
- CONF: Hyprland, Kitty, btop, Git
- JSONC: Waybar
- YAML: Lazygit
- CSS: Waybar styling

## Notes

- Hyprland plugins are loaded via `hyprpm reload -n` in autostart
- Multi-monitor setup uses split-monitor-workspaces plugin
- Gaming applications (Steam, Lutris, etc.) have window rules for borderless mode
- Steam is configured to launch on HDMI-A-1 monitor (TV) in Big Picture mode
- The setup uses custom Omarchy commands extensively - refer to Omarchy documentation for details
