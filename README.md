# Tokyo Night for Vim 9

A native Vim9-script port of [folke/tokyonight.nvim 4.14.1](https://github.com/folke/tokyonight.nvim/tree/d8e9ca64c0b8e574051f14bf1486ecd12b81de89). All four styles run in mainline Vim without Lua or Neovim.

| Command | Style | Background |
|---|---|---|
| `:colorscheme tokyonight-night` | Night | `#1a1b26` |
| `:colorscheme tokyonight-storm` | Storm | `#24283b` |
| `:colorscheme tokyonight-moon` | Moon | `#222436` |
| `:colorscheme tokyonight-day` | Day | `#e1e2e7` |

`:colorscheme tokyonight` selects Moon for a dark background and Day for a light background, or the explicitly configured style.

## Try the checkout

From the root of this repository, open the renderer in Vim using PowerShell:

```powershell
& 'C:/Program Files/Vim/vim.exe' -Nu NONE -c 'set runtimepath^=.' -c 'syntax enable' -c 'colorscheme tokyonight-moon' autoload/tokyonight.vim
```

## Install

Place this repository in a native startup package directory, such as `~/vimfiles/pack/themes/start/tokyonight.vim` on Windows or `~/.vim/pack/themes/start/tokyonight.vim` on Unix. Add `colorscheme tokyonight-night` to your vimrc to select a default.

With Packview, declare the local Git repository in your manifest (adjust the path to your checkout):

```json
{"name": "tokyonight.vim", "repo": "C:/Users/bri/Documents/GitHub/tokyonight.vim"}
```

Run `:PackviewInstall`, then select any style. For a Packview-managed theme, use `autocmd VimEnter * colorscheme tokyonight-night` to select it after package loading on future starts.

## Configuration

Set `g:tokyonight_options` before loading a style. This example works in a traditional vimrc:

```vim
let g:tokyonight_options = {
      \ 'style': 'moon',
      \ 'comments': 'italic',
      \ 'transparent': v:false,
      \ 'highlights': {'LineNr': {'fg': '#868faf'}},
      \ }
colorscheme tokyonight
```

| Option | Behavior |
|---|---|
| `style` | Default style for the generic colorscheme command. Explicit variant commands select the requested style. |
| `transparent`, `dim_inactive` | Use a transparent main background or dim inactive editor windows. Both default to false. Existing custom window colors are respected. |
| `day_brightness`, `light_style` | Set the Day brightness from 0.0 to 1.0 (default 0.3) and the dark palette to invert (default Night). |
| `comments`, `keywords`, `functions`, `variables` | Comma-separated Vim highlight attributes, e.g. `italic,bold`. Comments and keywords default to italic. An empty string clears that category’s attributes. |
| `floats`, `sidebars` | Select `dark`, `normal` or `transparent` for the corresponding upstream highlight groups. |
| `truecolor` | Try to enable RGB on load. Defaults to true. Set false to keep your current terminal mode. Indexed terminals use an xterm or basic ANSI approximation. |
| `terminal_colors` | Set Vim’s 16-color `g:terminal_ansi_colors` palette for new terminal buffers. Defaults to true. |
| `plugins` | All highlight modules are enabled by default. For a small selection use e.g. `{'all': v:false, 'ale': v:true, 'vim-gitgutter': v:true}`. Core groups are always included. |
| `colors`, `highlights` | Override named palette values or individual highlights. Use a group-name string to create a link. |
| `on_colors`, `on_highlights` | Optional functions to edit the final palette or highlights in place. They receive `(palette)` and `(groups, palette)` respectively. |
| `statusline_bold` | Make the primary airline mode segment bold. |

The Vim9 API `tokyonight#Colors('storm')` returns the palette. Nested upstream keys use underscores, e.g. `git_add`, `diff_delete`, `rainbow_1` and `ansi_blue_bright`.

## Editor and plugin support

The port carries the upstream editor, syntax, diagnostic and plugin highlight definitions. Vim consumers such as ALE, GitGutter, vim-sneak and Vimwiki can use their original group names. Standard Vim syntax groups work with regex-based filetypes. Neovim capture names such as `@variable.member` are exposed as valid Vim names such as `TokyoNightvariable_member`. Vim syntax files can link to them. Neovim-only plugins and parsers require their own runtime.

Matching statusline themes are included for vim-airline (`let g:airline_theme = 'tokyonight'`) and lightline (`let g:lightline = {'colorscheme': 'tokyonight'}`). The airline mode palette adapts the upstream lualine theme.

## Verification

Run `python test/check.py path/to/vim` to compare Vim's actual RGB highlight attributes, link targets and terminal colors with fingerprints from the pinned upstream source. The suite checks 1,005 upstream group definitions and all 16 terminal colors for each of the four variants, plus a customized Day palette, style switching, plugin filtering, statusline colors and dimmed-window cleanup. Python is used only for the test.

## Attribution

Adapted from Folke Lemaitre’s Tokyo Night colorscheme, inspired by Enkia’s [Tokyo Night for VS Code](https://github.com/enkia/tokyo-night-vscode-theme). The port retains the upstream [Apache 2.0 license](LICENSE). The Vim9 HSLuv conversion is adapted from Alexei Boronine’s implementation under the [MIT license](LICENSE-HSLuv).
