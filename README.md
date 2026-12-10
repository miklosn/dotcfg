# dotcfg

Dotfiles for macOS and Omarchy (Arch Linux) hosts, managed with
[chezmoi](https://www.chezmoi.io/).

```sh
chezmoi init --apply miklosn/dotcfg
```

## Omarchy hosts

On Omarchy, chezmoi also installs the
[Battery Max](https://github.com/miklosn/battery-max) shell bar widget into
`~/.config/omarchy/plugins/io.github.miklosn.battery-max`, pinned to a commit
in `.chezmoiexternal.toml`. It shows the charger's negotiated capacity in the
bar while plugged in, and the time left on battery (a five-minute average,
with an arrow when the draw is changing, and the draw once it passes 20 W),
and on click an energy card with power flow, half-hour graphs, battery
health and temperatures. To update it, point the URL at a newer commit and
replace the checksum with `sha256sum` of the new archive.

A `run_onchange_after_` script puts it after the network icon and moves
`omarchy.power` into the tray drawer. Omarchy owns
`~/.config/omarchy/shell.json`, so the layout is set through `omarchy bar`
rather than by managing that file.
