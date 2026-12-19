# Homebrew tap of Lux High Precision Audio

LuxPlayer and LuxDSP for macOS. How to install and use them is on [luxhpa.github.io](https://luxhpa.github.io).

```sh
brew tap luxhpa/tap
brew trust --tap luxhpa/tap
brew install luxplayer
brew install --cask luxdsp
```

The release flows of LuxPlayer and LuxDSP update the version and the checksums of `Formula/luxplayer.rb` and
`Casks/luxdsp.rb`.
