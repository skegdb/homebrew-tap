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

## Create or update a store

Run Skeg in read-write mode to create indexes, load vectors or update keys.
This command uses a directory in your home folder and listens on loopback.

```sh
skeg --mode rw --data-dir "$HOME/skeg-data" --addr 127.0.0.1:6379
```

Use the [first search guide](https://skegdb.com/docs/learn/first-search/) to
load vectors and search them. Press Ctrl+C to stop the server.

## Serve an existing store in read-only mode

Use `--mode serve` to read keys and search indexes in a prepared store.
Skeg rejects writes, index creation and maintenance commands in this mode.
Stop any process using the store before opening it with this command.

```sh
skeg --mode serve --data-dir "$HOME/skeg-data" --addr 127.0.0.1:6379
```

The Homebrew service also uses `--mode serve`. The formula supplies no data
directory, so the default is `./data` relative to the service's working
directory. Use the manual command above to choose the path explicitly. These
commands start and stop the Homebrew service.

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
