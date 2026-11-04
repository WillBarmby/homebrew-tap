# WillBarmby Homebrew tap

Apple Silicon macOS users can install tranpro with:

```shell
brew install WillBarmby/tap/tranpro
tp --version
```

The formula installs local transcription and optional speaker diarization. Model
weights download from Hugging Face on first use. The application library stays
in `~/Library/Application Support/tranpro` across formula upgrades.
