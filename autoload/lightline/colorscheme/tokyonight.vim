vim9script
# Port of the upstream Tokyo Night lightline palette.
import autoload '../../tokyonight.vim' as theme
import autoload '../../tokyonight/terminal.vim' as terminal

def Section(fg: string, bg: string): list<string>
    return [fg, bg, terminal.Index(fg), terminal.Index(bg)]
enddef

export def Refresh()
    var name = substitute(get(g:, 'colors_name', ''), '^tokyonight-', '', '')
    var p = theme.Colors(index(['day', 'storm', 'moon', 'night'], name) >= 0 ? name : '')
    var bar = [Section(p.black, p.blue), Section(p.blue, p.fg_gutter)]
    var muted = Section(p.dark3, p.bg)
    var middle = Section(p.fg_gutter, p.bg_statusline)
    var result = {
        normal: {left: bar, right: deepcopy(bar), middle: [Section(p.fg, p.bg_statusline)],
            error: [Section(p.black, p.error)], warning: [Section(p.black, p.warning)]},
        inactive: {left: [Section(p.blue, p.bg_statusline), muted], middle: [middle], right: [middle, muted]},
        tabline: {left: [Section(p.dark3, p.bg_highlight), muted], middle: [middle],
            right: [middle, muted], tabsel: [Section(p.blue, p.fg_gutter), muted]},
    }
    for [mode, color] in items({insert: p.green, visual: p.magenta, replace: p.red})
        result[mode] = {left: [Section(p.black, color), Section(p.blue, p.bg)]}
    endfor
    g:['lightline#colorscheme#tokyonight#palette'] = result
enddef

Refresh()
