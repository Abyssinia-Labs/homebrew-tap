# Abyssinia-Labs Homebrew tap

```sh
brew install abyssinia-labs/tap/latem
latem setup

brew install abyssinia-labs/tap/kist
```

[latem](https://github.com/Abyssinia-Labs/latem) runs your CI on machines you
own. This formula installs a latem release's own archive, for macOS and Linux,
arm64 and x86-64.

## Updating

`brew upgrade latem`. The running agent moves onto the new version by itself,
the first moment no build is in flight, and the service keeps starting
`$(brew --prefix)/opt/latem/bin/latem`, which every upgrade keeps current.
`latem update` is for installs Homebrew does not manage, and refuses this one.

## Where the checksums come from

[`bin/bump`](bin/bump) writes `Formula/latem.rb`. It downloads a release's
checksums manifest and its minisign signature, verifies the signature against
[`latem.pub`](latem.pub), and only then copies each platform's sha256 into the
formula. `latem.pub` is a copy of the key compiled into every latem binary,
`internal/selfupdate/trusted.pub` (key `D73938C642AD64D3`). Homebrew then
checks each download against that sha256, so an install from here rests on the
same signature `install.sh` and `latem update` check.

[`bump.yml`](.github/workflows/bump.yml) runs `bin/bump` hourly, tests the
result on macOS and Linux, and pushes it. To pick a release up at once:

```sh
gh workflow run bump.yml --repo Abyssinia-Labs/homebrew-tap
```

When latem's signing key is rotated, `latem.pub` changes in the same release
(latem's `docs/release.md`, §2).

## Kist

[Kist](https://github.com/Abyssinia-Labs/latem-vault) keeps secrets,
variables and files encrypted on your own devices. `Formula/kist.rb` installs a
release's own archive, for the same four platforms, the same way:
[`bin/bump-kist`](bin/bump-kist) verifies the release's checksums manifest
against [`kist.pub`](kist.pub), Kist's own release key (`3AE5705FBEDAB5B2`, not
latem's), before it writes a sha256.
[`bump-kist.yml`](.github/workflows/bump-kist.yml) runs it hourly, tests the
formula on macOS and Linux, and pushes it:

```sh
gh workflow run bump-kist.yml --repo Abyssinia-Labs/homebrew-tap
```

A change to what the formula installs, with no new release, goes in with
`bin/bump-kist --revise`, which raises its `revision` so `brew upgrade`
reinstalls it. When Kist's key is rotated, `kist.pub` changes here before the
first release the new key signs (Kist's `docs/release.md`).

### From PinkVault and latem vault

Kist was PinkVault in 0.7 and 0.8, with the formula `pinkvault`, and latem
vault before that, with `latem-vault`. Until kist 0.9.0 is released, the tap
keeps `Formula/pinkvault.rb` at 0.8.0. The first `bin/bump-kist` run, for
0.9.0, takes it out and has [`formula_renames.json`](formula_renames.json) name
`kist` as the new name of both, in the same commit. On a machine with pinkvault,
`brew update` (which `brew upgrade` runs first) moves the installed keg to
`kist`, and `brew upgrade` then installs 0.9.0.
`brew install abyssinia-labs/tap/pinkvault` installs `kist`.

A rename, not an `Aliases/` entry: an alias lets the old name install the new
formula, but Homebrew moves an installed formula only for a rename.

For 0.9 only, the formula also links `pinkvault` and `pink`, PinkVault's names,
to `kist`, which says first that it is `kist` now. kist has no short name.
After upgrading, `kist service install` replaces a service pinkvault installed.
