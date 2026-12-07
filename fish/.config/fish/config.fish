starship init fish | source

# Auto-select NVIDIA GPU for Zed if available
if grep -q "0x10de" /sys/bus/pci/devices/*/vendor
   # NVIDIA settings
end

# zoxide
zoxide init fish | source
export PATH="$HOME/.local/bin:$PATH"

# opencode
fish_add_path /home/asura/.opencode/bin

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
