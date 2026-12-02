**Perihelion:** The point on the orbit of a celestial body that is closest to the sun.

A hand-picked selection of my dotfiles.

| File | What it is |
|---|---|
| [`.config/bash/aliases_git`](.config/bash/aliases_git) | Short git commands that preview and ask before pushing, pulling or deleting. Run `ghelp` for the list. |
| [`.config/readline/inputrc`](.config/readline/inputrc) | Tab cycles through completions and all matches show at once. |
| [`.config/blesh/init.sh`](.config/blesh/init.sh) | [ble.sh](https://github.com/akinomyoga/ble.sh) colours and a prompt that names each machine after a planet. |

## Using them

- **Git aliases:** copy the file and `source` it from `~/.bashrc`. Note that `gc` and `gca` stage
  everything (`git add -A`) before committing.
- **inputrc:** copy to `~/.inputrc`, or point `INPUTRC` at it.
- **ble.sh:** needs ble.sh installed; copy to `~/.config/blesh/init.sh`. The prompt icon needs a
  Nerd Font.
