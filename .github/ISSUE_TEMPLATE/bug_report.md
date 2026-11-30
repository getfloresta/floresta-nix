---
name: 🐞 Bug report
about: Something in floresta-nix fails to evaluate, build or run
title: "[Bug] the summary of your report"
labels: bug
assignees: ''

---

**Describe the bug**  
<!-- A clear and concise description of what the bug is -->

**Affected area**  
<!-- Keep the ones that apply: build (lib/floresta-build.nix, lib/targets.nix), service (lib/floresta-service.nix), attestation (attest / verify), examples, ci -->

**Steps to Reproduce**  
<!-- The exact command or the minimal flake / NixOS configuration that reproduces it, e.g. `nix build .#florestad-aarch64-android-v0_10_0` -->

**Expected behavior**  
<!-- A clear and concise description of what you expected to happen -->

**Build environment**

<!--
- Host system: output of `nix eval --impure --raw --expr builtins.currentSystem`
- Nix version: output of `nix --version`
- floresta-nix revision: commit hash, or the `floresta-nix` entry of your flake.lock
- Distro and Floresta release, if a package is involved: e.g. `aarch64-android`, `0.10.0`
-->

**Logs**  
<!-- The relevant part of the output. For a build failure, `nix log <drv>` or the tail of `nix build -L`. -->

**Additional context**  
<!-- Add any other context about the problem here. -->
