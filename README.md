# NexonChat

NexonChat is a free, open-source, text-based client for the [Tox](https://tox.chat) peer-to-peer network. It provides end-to-end encrypted messaging without centralized servers, along with file sharing, voice and video calls, audio conferences, group chats, and built-in games.

## Author

[yk.danilo](https://github.com/daniloscimone/)

## Installation

See the [installation instructions](INSTALL.md) for dependencies and build options.

## Usage

Build and launch NexonChat:

```sh
make
./build/nexonchat
```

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
