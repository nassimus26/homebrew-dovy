# Homebrew tap for Dovy

[Dovy](https://dovy.cc) is a statically typed, compiled language that reads like Python or Kotlin and runs at native speed. This tap installs the `dovy` command on macOS (Apple silicon and Intel) and Linux (x86-64 and Arm):

```sh
brew install nassimus26/dovy/dovy
```

or, the same in two steps:

```sh
brew tap nassimus26/dovy
brew install dovy
```

`brew upgrade dovy` updates it. `dovy` carries the standard library and the runtime; building native programs uses the system C toolchain as the linker (on macOS: `xcode-select --install`). Then follow [Getting started](https://dovy.cc/docs/01-getting-started.html).

## How the formula is kept current

`Formula/dovy.rb` installs the prebuilt binaries attached to each [release of nassimus26/dovy](https://github.com/nassimus26/dovy/releases) and checks them against that release's `SHA256SUMS`. It is written by `scripts/render-formula.sh`; do not edit it by hand.

The **Bump formula** workflow renders the formula for a new release, installs it and runs `brew test` and `brew audit` on Linux, publishes it, then the **Test** workflow installs it on macOS (arm64 and x86-64) and Linux. The release workflow of nassimus26/dovy starts it when a release is published (with its `PACKAGES_TOKEN` secret); otherwise it runs every hour. To publish a given tag by hand: Actions, Bump formula, Run workflow, and enter the tag.

Other ways to install Dovy (apt, dnf, Scoop, winget, the install script) are on the [download page](https://dovy.cc/docs/24-tools-and-plugins.html).

## Licence

The formula and scripts are MIT or Apache 2.0, like Dovy.
