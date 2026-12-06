starship init fish | source
set fish_greeting ""

fish_vi_key_bindings

# Little details
abbr --add q exit

# Nixos Commands
abbr --add nsp nix-shell --run fish -p
abbr --add dev nix develop -c fish
abbr --add rebuild sudo nixos-rebuild switch --flake ~/.nixos/#default
abbr --add store-clean sudo nix-collect-garbage --delete-older-than 14d


