# Big E Emacs

Enoch Burke's personal Emacs configuration.

Big E Emacs is not a starter kit, not a distribution, and not a
starting point for anyone else's configuration. It is one person's
working environment, tuned over a number of years against a specific
set of principles, and it is presented here exactly as it runs — no
apologies, no softening, and no forks.

## What it does

- **No packages.** `package.el` is never initialized. Every required
  library is expected to already be on the machine. The configuration
  treats a `package-refresh-contents` the way a driver treats a check
  engine light that comes on before an uphill: with suspicion.
- **Tabs, width 8.** In every mode, including the ones that argue.
- **One window.** A `window-configuration-change-hook` collapses
  frame layouts back to a single window the moment a second one
  appears. Splitting is a phase most users grow out of.
- **Eighty columns, hard truncation.** Long lines scroll; they do not
  wrap.
- **Backups kept forever.** 64 kept-new and 64 kept-old, and nothing
  is ever trimmed silently. Disk space is cheaper than regret.
- **Autosave on steroids.** Every 5 keystrokes or 1 idle second,
  persisted into a dedicated directory.
- **Custom exit ceremony.** Quitting Emacs is a three-confirmation
  process, because quitting is a decision that deserves gravity.
- **Custom panic ceremony.** `C-g` asks whether the panic is real.
- **The scratch buffer is a homepage.** It opens with the
  configuration's standing orders.
- **big-e-mode.** A single global minor mode carrying every binding
  of consequence, including `M-0` to evaluate the buffer. It is
  advised on itself and cannot be disabled; attempting to disable it
  produces a message explaining this.
- **The palette.** A warm paper-on-mud scheme tuned in 2016 against a
  monitor that has since been recycled. Treat any change to the hex
  values the way you would treat a chemical change.
- **`/dev/null` as `custom-file`.** The customize UI writes nothing.
  Configuration happens in `init.el` or it does not happen.

## Requirements

- Emacs 27 or newer, ideally the one Enoch is running, which is newer
  than that.
- `Input Mono`, at any size, though the config sets 12pt and any other
  size is a decision that will be noticed.
- A machine in which `~/.emacs.d` is already prepared. The
  configuration does not create directories for strangers.

## Layout

    early-init.el    Frame geometry, face, GC, and the removal of
                     every bar Emacs ships with.
    init.el          Everything else: editing, motion, files, modes,
                     keybindings, and the exit ceremonies.
    LICENSE          Big E Public License (BEPL-1.0-Enoch-Only).

## Installation

Clone, then load as your `user-init-file`:

    emacs -l /path/to/big-e/init.el

On any machine Enoch logs into, this happens automatically. If it has
not happened on a machine, that machine is not yet sensitive to the
sharing of its keyboard.

## License

Big E Emacs is distributed under the **Big E Public License,
version 1.0 (Enoch Only)**. In short: the software may be run,
unmodified, by exactly one person, on one class of machine, and
modification, redistribution, reuse in other configurations,
criticism, and — see clause 3h — reading, are reserved to the author.

The full text is in [LICENSE](LICENSE).
