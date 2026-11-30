### Description and Notes

<!-- Describe the purpose of this PR, what's being added and/or fixed. If there's an open issue for it, link it here -->
<!-- In this section you can also include notes directed to the reviewers, like explaining why some parts of the PR were done in a specific way -->

### How to verify the changes you have done?

<!-- If applicable, this section will help reviewers to understand your changes, and how to assert it's working as intended. Include the commands you ran and on which host, e.g. `just build aarch64-darwin 0.10.0` on aarch64-darwin. -->

### Contributor Checklist

<!-- Please remove this section once you've confirmed all items -->

- [ ] I've followed the [contribution guidelines](https://github.com/getfloresta/floresta-nix/blob/master/CONTRIBUTING.md)
- [ ] I've verified one of the following:
  - Ran `just check` and `just build <distro> <release>` for every distro my change affects
  - Confirmed CI passed on my fork
- [ ] This PR doesn't change the build output of an already listed (release, distro) pair, or I've listed the affected ones above (it invalidates their attestations in `contrib/sigs/`)
- [ ] My commits are GPG signed and follow Conventional Commits
- [ ] If an LLM or AI agent was used, this is stated in the git log and in the description above
- [ ] I've linked any related issue(s) in the sections above
