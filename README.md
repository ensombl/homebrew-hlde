# HLDE for Homebrew

Install [HLDE](https://hlde.io), the High Level Development Environment, on a Mac:

```sh
brew install --cask ensombl/hlde/hlde
```

HLDE updates itself once installed. To remove it, with its settings:

```sh
brew uninstall --zap --cask hlde
```

This repository holds only the Homebrew cask, which points at the signed and notarized installer on
`downloads.hlde.io`. HLDE itself is proprietary software; its source code is not published here.
