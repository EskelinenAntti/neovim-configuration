# Neovim configuration

My very own Neovim configuration. My aim is to keep this minimal and utilize existing Neovim functionality as much as possible. Also, I'm writing most of my code with agents, so I use Neovim mostly for reading and reviewing code.

## Design principles

- Stick to Neovim defaults as much as possible.
- For rarely used operations, prefer user commands over keybinding.

## User commands

`:Review (pr|branch|local)`

A review flow built on top of Gitsigns plugin. `:Review` command will put changed files to quickfix list.

The command supports an optional mode argument:
- `pr` list PR changes
- `branch` list branch changes against default branch (main/master)
- `local` list uncommitted local changes

`:Reference (repo|github)`

Copy reference to line(s) under cursor.

The command takes in the reference type as argument. Following types are supported:
- `repo` Relative path from repostory root
- `github` Link to Github

## Plugins

There are not too many 3rd party plugins (last time I checked the number was 5). See `plugins/`.

Nothing too fancy here, just the usual LSP, git, fuzzy finding utilities one could expect to find from a Neovim configuration.
