vim9script
# Vim-airline adaptation of the upstream Tokyo Night lualine theme.
import autoload '../../tokyonight.vim' as theme
import autoload '../../tokyonight/terminal.vim' as terminal

def Section(fg: string, bg: string, attr: string = ''): list<string>
    return [fg, bg, terminal.Index(fg), terminal.Index(bg), attr]
enddef

export def Refresh()
    var style = substitute(get(g:, 'colors_name', ''), '^tokyonight-', '', '')
    var p = theme.Colors(index(['night', 'storm', 'moon', 'day'], style) >= 0 ? style : '')
    var result = {}
    var bold = get(get(g:, 'tokyonight_options', {}), 'statusline_bold', false) ? 'bold' : ''
    var middle = Section(p.fg_sidebar, p.bg_statusline)
    for [mode, accent] in items({normal: p.blue, insert: p.green, commandline: p.yellow,
            visual: p.magenta, replace: p.red, terminal: p.green1})
        result[mode] = airline#themes#generate_color_map(
            Section(p.black, accent, bold), Section(accent, p.fg_gutter), middle)
    endfor
    result.inactive = airline#themes#generate_color_map(Section(p.blue, p.bg_statusline, bold),
        Section(p.fg_gutter, p.bg_statusline, 'bold'), middle)
    g:['airline#themes#tokyonight#palette'] = result
enddef

Refresh()
