# WillBarmby Homebrew tap

Apple Silicon macOS users can install tranpro with:

```shell
brew install WillBarmby/tap/tranpro
tp --version
```

The formula installs local transcription and optional speaker diarization. Model
weights download from Hugging Face on first use. The application library stays
in `~/Library/Application Support/tranpro` across formula upgrades.

The formula downloads a checksum-verified Python 3.13 wheel bundle from the
corresponding GitHub release and installs it without accessing PyPI during
`brew install`. This bundle contains tranpro and its full dependency set for
Apple Silicon macOS 14 or newer.

If `tp` was previously installed with pipx, check which copy your shell finds:

```shell
which -a tp
/opt/homebrew/bin/tp --version
```

To make the Homebrew copy the default, uninstall the pipx copy with
`pipx uninstall tranpro` after you have verified the Homebrew installation.
