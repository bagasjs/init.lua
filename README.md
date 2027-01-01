# My Neovim Configuration

## Features
1. LSP

## Updates
### 2027-01-01

```yaml
working-version: Neovim 0.12.0. 
```

I started this update to ensure I can have the same editor behaviour
with less re-configuration especially when I am in a new devices.
This is also happened because I just upgraded my Neovim version on
my main device which broke everything.

The current version achieved it by basically hosting all the plugins
that I used in my own repository.

I also removed a lot of plugins in the way especially everything LSP
related is now will be managed manually. I am also still considering
whether to remove Treesitter and Telescope.

The future goal is to create my own Neovim distribution where
1. The entire plugins are directly here without the need to use any
package manager such as Lazy.nvim
2. Compiling Neovim from scratch by myself.
