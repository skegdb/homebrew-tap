<p align="center">
  <a href="https://skegdb.com/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://skegdb.com/brand/skeg-logo-color.svg">
      <img src="https://skegdb.com/brand/skeg-logo-black.svg" alt="Skeg" width="320">
    </picture>
  </a>
</p>

# Skeg Homebrew tap

Install the Skeg server and command-line tools on macOS with Apple Silicon
or on ARM64 Linux. The formulae install prebuilt release binaries.

[Website](https://skegdb.com/) ·
[Documentation](https://skegdb.com/docs/) ·
[Server releases](https://github.com/skegdb/skeg/releases) ·
[CLI releases](https://github.com/skegdb/skeg-cli/releases)

## Install

Install the server:

```sh
brew install skegdb/tap/skeg
skeg --version
```

Install the CLI for building and inspecting stores:

```sh
brew install skegdb/tap/skeg-cli
skeg-cli --version
```

For other platforms, see the [installation guide](https://skegdb.com/docs/install/).

## Run the server as a service

The Homebrew service starts Skeg with `--mode serve`. To start or stop it:

```sh
brew services start skeg
brew services stop skeg
```

The service writes standard output to `$(brew --prefix)/var/log/skeg.log` and
standard error to `$(brew --prefix)/var/log/skeg.err.log`.

## Upgrade

```sh
brew update
brew upgrade skegdb/tap/skeg
```

If you installed the CLI, upgrade it with `brew upgrade skegdb/tap/skeg-cli`.

Report installation and service issues in the [tap issue tracker](https://github.com/skegdb/homebrew-tap/issues).
