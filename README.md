<div align="center">
  <h1>tokyonight.vim</h1>
</div>

<p align="center">
  <a href="https://github.com/DanBradbury/tokyonight.vim/actions/workflows/tests.yaml" target="_blank"><img src="https://img.shields.io/github/actions/workflow/status/DanBradbury/tokyonight.vim/tests.yaml?branch=main&event=push&style=flat-square&logo=vim&logoColor=ffffff&label=CI&labelColor=1E40AF&color=347D39" alt="CI status" /></a>
  <a href="https://github.com/DanBradbury/tokyonight.vim/actions/workflows/lint.yaml" target="_blank"><img src="https://img.shields.io/github/actions/workflow/status/DanBradbury/tokyonight.vim/lint.yaml?branch=main&event=push&style=flat-square&logo=vim&logoColor=ffffff&label=vinter&labelColor=FAAF3F&color=347D39" alt="vinter lint status" /></a>
  <a href="https://www.vim.org" target="_blank"><img src="https://img.shields.io/badge/Vim-9.1%2B-019733?style=flat-square&logo=vim&logoColor=ffffff" alt="Requires Vim 9.1 or later" /></a>
  <a href="https://github.com/DanBradbury/tokyonight.vim/blob/main/LICENSE" target="_blank"><img src="https://img.shields.io/github/license/DanBradbury/tokyonight.vim?style=flat-square" alt="License" /></a>
</p>

**tokyonight.vim** is the Tokyo Night colorscheme for mainline Vim, written in Vim9 script. It is a port of [folke/tokyonight.nvim 4.14.1](https://github.com/folke/tokyonight.nvim/tree/d8e9ca64c0b8e574051f14bf1486ecd12b81de89) that runs all four styles without Lua or Neovim.

<table width="100%">
  <tr>
    <th>Moon</th>
    <th>Storm</th>
  </tr>
  <tr>
    <td width="50%">
      <img src="https://github.com/user-attachments/assets/82df38cb-58d9-4b55-b563-d10e92dcf3bb" />
    </td>
    <td width="50%">
      <img src="https://github.com/user-attachments/assets/13288163-e150-4c3b-86fa-a9d2fc84427c" />
    </td>
  </tr>
  <tr>
    <th>Night</th>
    <th>Day</th>
  </tr>
  <tr>
    <td width="50%">
      <img src="https://github.com/user-attachments/assets/570122aa-559e-4d41-8489-12f4cf320101" />
    </td>
    <td width="50%">
      <img src="https://github.com/user-attachments/assets/8b89ac59-3cd1-4b4a-9a42-ffacf1830e2d" />
    </td>
  </tr>
</table>

## Styles

| Command | Style | Background |
|---|---|---|
| `:colorscheme tokyonight-night` | Night | `#1a1b26` |
| `:colorscheme tokyonight-storm` | Storm | `#24283b` |
| `:colorscheme tokyonight-moon` | Moon | `#222436` |
| `:colorscheme tokyonight-day` | Day | `#e1e2e7` |

`:colorscheme tokyonight` selects Moon for a dark background and Day for a light background, or the explicitly configured style. Changing `background` while a variant is active switches between Day and the last dark style.

## Install

Clone the repository into a native package directory.

**Windows (PowerShell)**

```powershell
git clone https://github.com/DanBradbury/tokyonight.vim.git "$HOME/vimfiles/pack/themes/start/tokyonight.vim"
```

**Linux or macOS**

```sh
git clone https://github.com/DanBradbury/tokyonight.vim.git ~/.vim/pack/themes/start/tokyonight.vim
```

Then select a style in your vimrc:

```vim
syntax enable
colorscheme tokyonight-night
```

### Packview

With [Packview](https://github.com/DanBradbury/packview.vim), add the theme to your plugin list. Packview loads plugins after your vimrc has been read, so select the style on `VimEnter`:

```vim
let g:packview_plugins = [
      \ {'repo': 'DanBradbury/tokyonight.vim'},
      \ ]

autocmd VimEnter * ++nested colorscheme tokyonight-night
```

Restart Vim and run `:PackviewInstall`.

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
| `airline` | Switch airline to the Tokyo Night theme along with the colorscheme. Defaults to true. |
| `statusline_bold` | Make the primary airline mode segment bold. |

The Vim9 API `tokyonight#Colors('storm')` returns the palette. Nested upstream keys use underscores, e.g. `git_add`, `diff_delete`, `rainbow_1` and `ansi_blue_bright`.

## Editor and plugin support

The port carries the upstream editor, syntax, diagnostic and plugin highlight definitions. Vim consumers such as ALE, GitGutter, vim-sneak and Vimwiki can use their original group names. Standard Vim syntax groups work with regex-based filetypes. Neovim capture names such as `@variable.member` are exposed as valid Vim names such as `TokyoNightvariable_member`. Vim syntax files can link to them. Neovim-only plugins and parsers require their own runtime.

Day differs from upstream in one place: its tabs look like editor tabs, with a light selected tab, muted inactive tabs and a gray fill. This applies to Vim’s tab line and to airline’s.

Matching statusline themes are included for vim-airline and lightline. With airline loaded, `:colorscheme tokyonight` switches airline to the matching theme, and switching to another colorscheme brings your earlier airline theme back. For lightline, set it yourself (`let g:lightline = {'colorscheme': 'tokyonight'}`). The airline mode palette adapts the upstream lualine theme.

## Development

To try a checkout without installing it, run this from the repository root in PowerShell. Adjust the path to your Vim executable.

```powershell
& 'C:/Program Files/Vim/vim.exe' -Nu NONE -c 'set runtimepath^=.' -c 'syntax enable' -c 'colorscheme tokyonight-moon' autoload/tokyonight.vim
```

### Tests

Run `python test/check.py path/to/vim` to compare Vim's actual RGB highlight attributes, link targets and terminal colors with fingerprints from the pinned upstream source. The suite checks 1,005 upstream group definitions and all 16 terminal colors for each of the four variants (apart from the Day tab line, which is checked separately), plus a customized Day palette, style switching, plugin filtering, statusline colors and dimmed-window cleanup. Python is used only for the test.

## Attribution

Adapted from Folke Lemaitre’s Tokyo Night colorscheme, inspired by Enkia’s [Tokyo Night for VS Code](https://github.com/enkia/tokyo-night-vscode-theme). The port retains the upstream [Apache 2.0 license](LICENSE). The Vim9 HSLuv conversion is adapted from Alexei Boronine’s implementation under the [MIT license](LICENSE-HSLuv).
