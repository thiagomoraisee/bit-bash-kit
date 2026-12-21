# Bit Bash Kit

A modular CLI toolkit to install and set up tools in a productive Linux development environment.

Each individual instalation/configuration scripts is stored inside `tools/` directory. The main `install.sh` automatically discovers and lists everything available. No need to edit the orchestrator when adding new configurations.

## Structure

```text
bit-bash-kit/
├── install.sh          # Main installer (auto-discovers modules in tools/)
├── README.md
└── tools/              # Self-contained packages per tool
    ├── bash/           # PS1, aliases, and shell configs
    ├── nvim/           # Neovim installation and config
    ├── tmux/           # tmux installation and config
    └── fonts/          # Nerd Fonts
```

## Usage

```
git clone [https://github.com/YOUR_USERNAME/BitBashKit.git](https://github.com/YOUR_USERNAME/bit-bash-kit.git)
cd bit-bash-kit/
chmod +x install.sh
```

### Interactive mode (choose what to install from the menu):

```
./install.sh
```

### Direct mode (CLI):

```
./install.sh bash nvim tmux   # install only the specified modules
./install.sh all              # install everything
```

## Adding a New Tool

1. Create a folder in tools/<name>/.
2. Add an executable install.sh script inside it (along with the tool's config files).
3. Done — it will automatically appear in the ./install.sh menu.
