vim9script
# Native Vim9 renderer for folke/tokyonight.nvim.
import autoload './tokyonight/palette.vim' as palette
import autoload './tokyonight/groups.vim' as definitions
import autoload './tokyonight/terminal.vim' as terminal

import autoload './tokyonight/plugins.vim' as plugins

var last_dark: string = 'moon'

def Options(style: string): dict<any>
    var opt: dict<any> = {style: style, light_style: 'day', day_brightness: 0.3,
        transparent: false, dim_inactive: false, terminal_colors: true, truecolor: true,
        comments: 'italic', keywords: 'italic', functions: '', variables: '',
        floats: 'dark', sidebars: 'dark', airline: true, plugins: {}, colors: {}, highlights: {}}
    extend(opt, get(g:, 'tokyonight_options', {}))
    if !empty(style)
        opt.style = style
    elseif empty(opt.style)
        opt.style = &background ==# 'light' ? 'day' : 'moon'
    endif
    for choice in [opt.style, opt.light_style]
        if index(['night', 'storm', 'moon', 'day'], choice) < 0
            throw 'Unknown Tokyo Night style: ' .. choice
        endif
    endfor
    opt.plugins = plugins.Options(opt.plugins)
    return opt
enddef

def Palette(opt: dict<any>): dict<string>
    var p: dict<string> = extend(palette.Build(opt), opt.colors)
    if has_key(opt, 'on_colors')
        call(opt.on_colors, [p])
    endif
    return p
enddef

export def Colors(style: string): dict<string>
    return Palette(Options(style))
enddef

def Paint(name: string, spec: any): void
    if type(spec) == v:t_string
        execute 'highlight! link ' .. name .. ' ' .. spec
        return
    endif
    var attrs: list<string> = split(get(spec, 'attrs', ''), ',')
    for key in ['bold', 'italic', 'underline', 'undercurl', 'reverse', 'strikethrough', 'nocombine']
        if get(spec, key, false)
            add(attrs, key)
        endif
    endfor
    var flags: string = empty(attrs) ? 'NONE' : join(attrs, ',')
    var fg: string = get(spec, 'fg', 'NONE')
    var bg: string = get(spec, 'bg', 'NONE')
    var sp: string = get(spec, 'sp', 'NONE')
    execute $'highlight {name} term={flags} gui={flags} cterm={flags} guifg={fg} guibg={bg} guisp={sp} ctermfg={terminal.Index(fg)} ctermbg={terminal.Index(bg)}'
enddef

export def Apply(style: string): void
    var opt: dict<any> = Options(style)
    var background: string = opt.style ==# 'day' ? 'light' : 'dark'
    if get(g:, 'colors_name', '') ==# 'tokyonight-' .. opt.style && &background !=# background
        opt.style = &background ==# 'light' ? 'day' : last_dark
    endif
    if opt.style !=# 'day'
        last_dark = opt.style
    endif
    if opt.truecolor && exists('+termguicolors') && !&termguicolors
        try
            set termguicolors
        catch /E954:/
            # Windows console hosts without RGB use the ANSI palette.
        endtry
    endif
    unlet! g:colors_name
    execute 'set background=' .. (opt.style ==# 'day' ? 'light' : 'dark')
    highlight clear
    if exists('g:syntax_on')
        syntax reset
    endif
    var p: dict<string> = Palette(opt)
    var groups: dict<any> = definitions.Build(p, opt)
    extend(groups, {
        TokyoNightlsp_type_struct: 'Structure', TokyoNightlsp_type_typeParameter: 'Type',
        DiagnosticFloatingError: 'DiagnosticError', DiagnosticFloatingWarn: 'DiagnosticWarn',
        DiagnosticFloatingHint: 'DiagnosticHint', DiagnosticFloatingInfo: 'DiagnosticInfo',
        PopupSelected: 'PmenuSel', PopupNotification: 'NormalFloat', Terminal: 'Normal',
        markdownH1: 'TokyoNightmarkup_heading_1_markdown', markdownH2: 'TokyoNightmarkup_heading_2_markdown',
        markdownH3: 'TokyoNightmarkup_heading_3_markdown', markdownH4: 'TokyoNightmarkup_heading_4_markdown',
        markdownH5: 'TokyoNightmarkup_heading_5_markdown', markdownH6: 'TokyoNightmarkup_heading_6_markdown',
    }, 'keep')
    extend(groups, opt.highlights)
    if has_key(opt, 'on_highlights')
        call(opt.on_highlights, [groups, p])
    endif
    Paint('Normal', remove(groups, 'Normal'))
    for [name, spec] in items(groups)
        Paint(name, spec)
    endfor
    if opt.terminal_colors
        g:terminal_ansi_colors = palette.Ansi(p)
    endif
    g:colors_name = 'tokyonight-' .. opt.style
    if exists('*airline#themes#tokyonight#Refresh')
        airline#themes#tokyonight#Refresh()
    endif
    if exists('*lightline#colorscheme#tokyonight#Refresh')
        lightline#colorscheme#tokyonight#Refresh()
    endif
    if opt.airline
        UseAirline()
    endif
    augroup tokyonight_windows
        autocmd!
        if opt.dim_inactive
            autocmd WinLeave * call tokyonight#DimWindow()
            autocmd WinEnter * call tokyonight#RestoreWindow()
            autocmd ColorSchemePre * call tokyonight#StopDimming()
        endif
    augroup END
    if opt.dim_inactive
        for win in getwininfo()
            if win.winid != win_getid()
                win_execute(win.winid, 'call tokyonight#DimWindow()')
            endif
        endfor
    endif
enddef

# Airline keeps a theme named in the vimrc whatever the colorscheme, so ask it
# to switch, and give the earlier theme back when Tokyo Night is left.
def UseAirline(): void
    if !get(g:, 'loaded_airline', false) || exists(':AirlineTheme') != 2
        return
    endif
    var current: string = get(g:, 'airline_theme', '')
    if current !=# 'tokyonight'
        g:tokyonight_previous_airline = current
        execute 'AirlineTheme tokyonight'
    endif
    augroup tokyonight_airline
        autocmd!
        autocmd ColorScheme * ++nested call tokyonight#LeaveAirline()
    augroup END
enddef

export def LeaveAirline(): void
    if get(g:, 'colors_name', '') =~# '^tokyonight'
        return
    endif
    autocmd! tokyonight_airline
    var previous = get(g:, 'tokyonight_previous_airline', '')
    # Airline may already have picked a theme matching the new colorscheme.
    if get(g:, 'airline_theme', '') ==# 'tokyonight' && !empty(previous)
        execute 'AirlineTheme ' .. previous
    endif
enddef

export def DimWindow(): void
    if win_gettype() ==# '' && empty(&l:wincolor)
        setwinvar(0, 'tokyonight_dimmed', true)
        setlocal wincolor=NormalNC
    endif
enddef

export def RestoreWindow(): void
    if get(w:, 'tokyonight_dimmed', false)
        if &l:wincolor ==# 'NormalNC'
            setlocal wincolor=
        endif
        unlet w:tokyonight_dimmed
    endif
enddef

export def StopDimming(): void
    augroup tokyonight_windows
        autocmd!
    augroup END
    for win in getwininfo()
        win_execute(win.winid, 'call tokyonight#RestoreWindow()')
    endfor
enddef
