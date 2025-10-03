# omarchy-nvim-theme-fix
Some lua files to dynamically change themes with omarchy with lazy.nvim.

## Why?
If you are like me you spent a lot of your time setting up your neovim. Then you download Omarchy only to realize the themes in neovim don't automatically change! How can you show all your friends and enemies how cool your setup is if neovim colors don't change on their own!

That's why.

# Install

The reasoning behind everything is under the install section. If you have custom/additional themes refer to "Additional themes" below.

This assumes you have your neovim setup across multiple files, adjust according to your personal setup.

## Themes.lua
Put `themes.lua` somewhere where lazy.nvim can reach it.

## Watcher.lua
Put `watcher.lua` somewhere lazy.nvim cannot reach.

## Omarchy-theme-set-neovim
Put `omarchy-theme-set-neovim` inside the `bin` directory of Omarchy. By default it is `~/.local/share/omarchy/bin/`. Check the directories inside the file to check if it matches your setup.

Don't forget to make it executable with `chmod +x omarchy-theme-set-neovim`.

## Omarchy-theme-set
Replace the default `omarchy-theme-set` inside `~/.local/share/omarchy/bin/` or, even better, add `omarchy-theme-set-neovim` to the bottom of the already existing file. If you replaced the file make sure it is executable.

## Themes
Replace `neovim.lua` inside each theme directory in `~/.local/share/omarchy/themes/` with `neovim.txt` found in this repo, in their respective folders.

# How it works
This section explains how the switching works.

## Themes.lua
Installs and loads every theme specified. This is to avoid lazy.nvim opening and installing the theme all the time. All of the themes together take very little time to load so this doesn't impact performance. The theme only gets applied if its name matches that of the first line of `theme.txt`. The background gets decided based on the second line in the file (dark/light). If you want to change some setting within `config = function ()` it is possible to overwrite it in the themes table, just make sure it includes the logic inside of the default `config = function()`.

## Watcher.lua
The file responsible for the dynamic part. Watches the `theme.txt` file for changes. **Doesn't work with symlinks**. The file has to be hard copied for the change to work. Since you are on Omarchy the system file watching part should work.

## Omarchy-theme-set-neovim
Makes a copy based on the current theme in `.config`.

## Themes
The source file. Without it the theme changing won't work.

# Additional themes
To install additional themes add the repo and set the name in `themes.lua`. The name set needs to match the one run with the `:colorscheme` or `:lua vim.cmd.colorscheme` command. If your custom theme includes `neovim.lua` file, replace it with a `neovim.txt` file where the first line matches the name and the second line matches the background (light/dark).

## Example
The [ash theme](https://github.com/bjarneo/omarchy-ash-theme) can be downloaded by following the instructions on the github page, adding this line to `themes.lua`:

```lua
  { repo = 'bjarneo/ash.nvim', name = 'ash' },
```

Changing the `neovim.lua` to `neovim.txt` with the name ("ash") being the first line and mode ("dark") being the second line. Then setting the same theme again. Make sure you restart neovim beforehand as Lazy needs to download the theme.

This doesn't work for themes editing LazyVim colors directly, like [aetheria](https://github.com/JJDizz1L/aetheria). I am too lazy to figure out how to do this so if you find out make a pull request, pls.
