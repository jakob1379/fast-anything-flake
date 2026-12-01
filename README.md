# fast-anything-flake

Nix flake for [fast-anything](https://github.com/EL4CTEO/fast-anything).

```sh
nix run github:jakob1379/fast-anything-flake -- --help
```

Outputs: `packages.default`, `overlays.default`, `checks`, `devShells.default`.

## Development

`nix develop` installs the git hooks (nixfmt, deadnix, statix, flake-checker,
actionlint, zizmor, betterleaks, codespell, ...). CI runs `nix flake check`,
which builds the package (with upstream's test suite and a version check) and
runs every hook on all files.

## Bumping

Get the new source hash with
`nurl https://github.com/EL4CTEO/fast-anything <tag>` and the vendor hash with
`nurl -e '(<fetchCargoVendor expr with hash = "">).vendorStaging'`.
