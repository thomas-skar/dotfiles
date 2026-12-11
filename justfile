
[doc("list recipes")]
[private]
default:
    @just --list --justfile {{ justfile() }}

[doc("run recipe")]
run recipe="":
    #!/usr/bin/env bash
    recipe="{{ recipe }}"
    if [[ -n "$recipe" ]]; then
      just --justfile {{ justfile() }} $recipe
      exit
    fi
    just --choose --justfile {{ justfile() }}

[doc("stage files")]
[private]
add:
    git add .

[doc("run system-manager switch")]
switch: add
    nix run 'github:numtide/system-manager' --extra-experimental-features "nix-command flakes" --accept-flake-config -- switch --sudo --flake .#systemConfigs.default

alias s := switch

[doc("run system-manager switch with --refresh")]
refresh: add
    nix run 'github:numtide/system-manager' --extra-experimental-features "nix-command flakes" -- switch --sudo --refresh --flake .#systemConfigs.default

alias r := refresh

[doc("run system-manager build")]
build: add
    nix run 'github:numtide/system-manager' --extra-experimental-features "nix-command flakes" -- build --flake .#systemConfigs.default

alias b := build

[doc("update nix flake input")]
update input="": add
    nix flake update {{ input }}

alias u := update

[doc("show nix flake outputs")]
show:
    nix flake show

[doc("check if nix flake is up-to-date")]
check:
    nix flake check

[doc("run nix garbage collection")]
clean:
    sudo /run/system-manager/sw/bin/nix-env --delete-generations old --profile /nix/var/nix/profiles/system-manager-profiles/system-manager
    nix-collect-garbage -d

alias d := clean

[doc("show nix dependency graph")]
tree:
    nix-tree --derivation .#systemConfigs.default

alias t := tree
