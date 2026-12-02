# TODO: replace recipes w/ home.activation scripts: config.custom.repoPath = "/home/<username>/repo"

[private]
default:
    @just --list --justfile symlink.just

[private]
script target source:
    #!/usr/bin/env fish
    if test -e "$HOME/{{ target }}"
      if test -L "$HOME/{{ target }}"
        rm "$HOME/{{ target }}"
        ln -s "$(pwd)/{{ source }}" "$HOME/{{ target }}"
      else if test -d "$HOME/{{ target }}"
        rm -r "$HOME/{{ target }}"
        ln -s "$(pwd)/{{ source }}" "$HOME/{{ target }}"
      end
    else
      ln -s "$(pwd)/{{ source }}" "$HOME/{{ target }}"
    end

all: yazi

fish:
    just --justfile symlink.just script ".config/fish/functions" "modules/shell/fish/functions"

yazi:
    just --justfile symlink.just script ".config/yazi/yazi.toml" "modules/shell/yazi/yazi.toml"
    just --justfile symlink.just script ".config/yazi/theme.toml" "modules/shell/yazi/theme.toml"
    just --justfile symlink.just script ".config/yazi/keymap.toml" "modules/shell/yazi/keymap.toml"
