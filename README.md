# NexonChat 1.0.1

```text
███╗   ██╗███████╗██╗  ██╗ ██████╗ ███╗   ██╗
████╗  ██║██╔════╝╚██╗██╔╝██╔═══██╗████╗  ██║
██╔██╗ ██║█████╗   ╚███╔╝ ██║   ██║██╔██╗ ██║
██║╚██╗██║██╔══╝   ██╔██╗ ██║   ██║██║╚██╗██║
██║ ╚████║███████╗██╔╝ ██╗╚██████╔╝██║ ╚████║
╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝
```

NexonChat is a free, open-source, text-based client for the [Tox](https://tox.chat) peer-to-peer network. It provides end-to-end encrypted messaging without centralized servers, along with file sharing, voice and video calls, audio conferences, group chats, and built-in games.

## Author

[yk.danilo](https://github.com/daniloscimone/)

## Installation

On macOS (with [Homebrew](https://brew.sh)), Debian/Ubuntu, or Arch Linux, run the installer from the project directory:

```sh
./install.sh
```

The script installs the required build dependencies, compiles NexonChat in release mode, and installs it on the system. On macOS it disables X11 focus tracking and X11 video calls; native macOS video support remains a work in progress. After installation, launch NexonChat with `nexonchat`, `nexon`, or `chat`. It may ask for an administrator password. For manual builds and other Linux distributions, see the [installation instructions](INSTALL.md).

NexonChat currently has no native Windows support. An experimental PowerShell installer for WSL is available at [`install-windows.ps1`](install-windows.ps1), and [`uninstall-windows.ps1`](uninstall-windows.ps1) removes it from WSL; it does not produce a native `.exe` and requires Windows 10/11 with virtualization enabled. A native `.exe` will require porting the application and its dependencies to Windows.

## Usage

Build and launch NexonChat:

```sh
make
./build/nexonchat
```

After installation, use any of these commands from the terminal:

```sh
nexonchat
nexon
chat
```

To uninstall NexonChat on macOS or Linux:

```sh
./uninstall.sh
```

The uninstaller removes NexonChat, aliases, desktop files, and man pages. It does not delete Tox profiles or chat logs.

NexonChat uses keyboard shortcuts and slash commands. Use `Ctrl+O` and `Ctrl+P` to switch between windows, `/add {ADDRESS}` to add a contact, and `/help` to see the available commands and shortcuts.

Run `nexonchat --help` to see the available startup options. For example, `nexonchat --file my_profile.tox` selects a different profile, and `nexonchat --force-tcp` disables UDP/direct connections.

## Settings

On first launch, NexonChat creates its configuration under the user's Tox configuration directory (`~/.config/tox` on Linux). The settings control the interface, logging, sound notifications, keyboard shortcuts, contact names, and time format.

## Troubleshooting

If the program cannot find `libtoxcore.so.0` after installation under `/usr/local`, try:

```sh
sudo ldconfig
```

If that does not resolve the issue, add `/usr/local/lib/` to the system's library search path and run `sudo ldconfig` again.
