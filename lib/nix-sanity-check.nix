# SPDX-License-Identifier: MIT OR Apache-2.0
#
# The lint gate for this repository's Nix code: nixfmt for formatting,
# deadnix for bindings nothing reads, nil for language diagnostics and
# statix for anti-patterns. The same four tools the dev shell ships, run
# the same way, with no hook framework in between.
#
# `nix flake check` runs it, and so can a git hook of your own:
#
#     nix build .#checks.<system>.nix-sanity-check
#
# Every tool runs even when an earlier one fails, so one commit sees every
# complaint instead of one per round trip.
#
# `src` is the fileset flake.nix lists: a .nix file is linted once it is
# named there.
{ pkgs, src }:

pkgs.runCommand "nix-sanity-check"
  {
    nativeBuildInputs = with pkgs; [
      deadnix
      nil
      nixfmt
      statix
    ];
  }
  ''
    cd ${src}

    files=$(find . -type f -name '*.nix' | sort)
    echo "nix-sanity-check: linting"
    echo "$files" | sed 's/^/  /'

    status=0

    echo "== nixfmt --check =="
    nixfmt --check $files || status=1

    echo "== deadnix =="
    deadnix --fail $files || status=1

    echo "== nil diagnostics =="
    nil diagnostics $files || status=1

    echo "== statix check =="
    statix check --format errfmt . || status=1

    if [ "$status" -ne 0 ]; then
      echo "nix-sanity-check: see the failures above" >&2
      exit 1
    fi

    echo "nix-sanity-check: clean"
    touch $out
  ''
