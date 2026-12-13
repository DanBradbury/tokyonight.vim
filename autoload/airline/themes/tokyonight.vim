vim9script
# Vim-airline adaptation of the upstream Tokyo Night lualine theme.
import autoload '../../tokyonight.vim' as theme
import autoload '../../tokyonight/terminal.vim' as terminal
import autoload '../../tokyonight/palette.vim' as palette

def Section(fg: string, bg: string, attr: string = ''): list<string>
    return [fg, bg, terminal.Index(fg), terminal.Index(bg), attr]
enddef

export def Refresh(): void
    var style: string = substitute(get(g:, 'colors_name', ''), '^tokyonight-', '', '')
    var p: dict<string> = theme.Colors(index(['night', 'storm', 'moon', 'day'], style) >= 0 ? style : '')
    var result: dict<any> = {}
    var bold: string = get(get(g:, 'tokyonight_options', {}), 'statusline_bold', false) ? 'bold' : ''
    var middle: list<string> = Section(p.fg_sidebar, p.bg_statusline)
    for [mode, accent] in items({normal: p.blue, insert: p.green, commandline: p.yellow,
            visual: p.magenta, replace: p.red, terminal: p.green1})
        result[mode] = airline#themes#generate_color_map(
            Section(p.black, accent, bold), Section(accent, p.fg_gutter), middle)
    endfor
    result.inactive = airline#themes#generate_color_map(Section(p.blue, p.bg_statusline, bold),
        Section(p.fg_gutter, p.bg_statusline, 'bold'), middle)
    # Day draws editor-style tabs: the selected one joins the text area.
    if style ==# 'day'
        var selected: list<string> = Section(p.fg, p.bg, 'bold')
        var other: list<string> = Section(p.comment, palette.Blend(p.bg, 0.88, '#000000'))
        var label: list<string> = Section(p.fg_sidebar, palette.Blend(p.bg, 0.88, '#000000'), 'bold')
        var tabs: dict<any> = {airline_tablabel: label, airline_tabtype: label,
            airline_tabfill: Section(p.comment, p.black)}
        for name in ['airline_tabsel', 'airline_tabmod']
            tabs[name] = selected
            tabs[name .. '_right'] = selected
        endfor
        for name in ['airline_tab', 'airline_tabhid', 'airline_tabmod_unsel']
            tabs[name] = other
            tabs[name .. '_right'] = other
        endfor
        result.tabline = tabs
    endif
    extend(g:, {'airline#themes#tokyonight#palette': result})
enddef

Refresh()
