# vvvv-cli

Install [vvvv-cli](https://vvvv.org/cli/), to work on [vvvv](https://vvvv.org) patches from the command line, on
Windows x64 or arm64.

In PowerShell:

```powershell
irm https://vvvv.org/cli/install.ps1 | iex
```

In cmd:

```bat
powershell -ExecutionPolicy ByPass -c "irm https://vvvv.org/cli/install.ps1 | iex"
```

[site/install.ps1](site/install.ps1) puts `vvvv-cli.exe` into `%LOCALAPPDATA%\vvvv\bin`, runs `vvvv-cli install`, which gets
the newest vvvv of its channel that it works with, and then `vvvv-cli self-install`, which puts that folder into your PATH
and ends with what vvvv-cli is and the command to start with.

The page shows the install line and a few examples of the commands, nothing else. Like what vvvv-cli prints, it informs and
never asks the reader to change something of their own; the rule is in the root AGENTS.md of the vvvv repository ("What
vvvv-cli says to an agent").

[site/](site/) is what https://vvvv.org/cli/ serves. A push to `main` that changes it uploads it there
([deploy.yml](.github/workflows/deploy.yml)); the workflow can also be started by hand.
