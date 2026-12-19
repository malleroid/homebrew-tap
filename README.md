# Malleroid Tap

## Install

```sh
brew install malleroid/tap/audiotail
```

Or `brew tap malleroid/tap` and then `brew install audiotail`.

Bottles are built for Apple Silicon on macOS 15 (Sequoia) and later.
On macOS 14 (Sonoma) and on Intel Macs, Homebrew builds audiotail from source.

## Formulae

| Formula | Description |
| --- | --- |
| [audiotail](https://github.com/malleroid/audiotail) | Stream the audio of selected macOS apps to stdout as PCM |

## Releasing a new version

Formula updates come from each project's release workflow. Pushing a `v*` tag in
the project opens a pull request named `<formula> <version>` in this repository.

1. Wait for the `brew test-bot` checks on the pull request to pass. They build
   the bottles and upload them as workflow artifacts.
2. Do not merge the pull request. Open **Actions > brew pr-pull > Run workflow**,
   and enter the pull request number (and optionally its head commit SHA).
   From the CLI:

   ```sh
   gh workflow run publish.yml -R malleroid/homebrew-tap -f pull_request=<number>
   ```

3. The workflow uploads the bottles to a GitHub Release, adds the `bottle do`
   block, pushes the commits to `main`, and closes the pull request.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
