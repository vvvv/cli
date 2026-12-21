# vvvv-cli

Install [vvvv-cli](https://vvvv.github.io/cli/), to work on [vvvv](https://vvvv.org) patches from the command line, on
Windows x64 or arm64.

In PowerShell:

```powershell
irm https://vvvv.github.io/cli/install.ps1 | iex
```

In cmd:

```bat
powershell -ExecutionPolicy ByPass -c "irm https://vvvv.github.io/cli/install.ps1 | iex"
```

[install.ps1](install.ps1) puts `vvvv-cli.exe` into `%LOCALAPPDATA%\vvvv\bin` and that folder into your PATH, then runs
`vvvv-cli install`, which gets the newest vvvv that vvvv-cli works with. The landing page is [index.html](index.html),
served by GitHub Pages from `main`.
