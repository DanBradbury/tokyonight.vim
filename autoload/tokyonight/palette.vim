vim9script
# Tokyo Night palette calculations, translated from the upstream Lua.
import autoload './swatches.vim' as swatches
import autoload './hsluv.vim' as hsluv

export def Blend(fg: string, alpha: float, bg: string): string
    var hex: string = '#'
    for i in [1, 3, 5]
        var top: number = str2nr(strpart(fg, i, 2), 16)
        var bottom: number = str2nr(strpart(bg, i, 2), 16)
        hex ..= printf('%02x', float2nr(floor(alpha * top + (1.0 - alpha) * bottom + 0.5)))
    endfor
    return hex
enddef

export def Build(opt: dict<any>): dict<string>
    var base: string = opt.style ==# 'day' ? opt.light_style : opt.style
    if base ==# 'day'
        base = 'night'
    endif
    var p: dict<string> = swatches.Base(base)
    if base ==# 'night'
        extend(p, {bg: '#1a1b26', bg_dark: '#16161e', bg_dark1: '#0C0E14'})
    endif
    if opt.style ==# 'day'
        map(p, (_, hex) => hsluv.Invert(hex, opt.day_brightness))
        p.bg_dark = Blend(p.bg, 0.9, p.fg)
        p.bg_dark1 = Blend(p.bg_dark, 0.9, p.fg)
    endif
    p.none = 'NONE'
    p.diff_add = Blend(p.green2, 0.25, p.bg)
    p.diff_delete = Blend(p.red1, 0.25, p.bg)
    p.diff_change = Blend(p.blue7, 0.15, p.bg)
    p.diff_text = p.blue7
    p.git_ignore = p.dark3
    p.black = Blend(p.bg, 0.8, '#000000')
    p.border = p.black
    p.border_highlight = Blend(p.blue1, 0.8, p.bg)
    p.bg_popup = p.bg_dark
    p.bg_statusline = p.bg_dark
    for [key, style] in items({sidebar: opt.sidebars, float: opt.floats})
        p['bg_' .. key] = style ==# 'transparent' ? p.none : (style ==# 'dark' ? p.bg_dark : p.bg)
    endfor
    p.bg_visual = Blend(p.blue0, 0.4, p.bg)
    p.bg_search = p.blue0
    p.fg_sidebar = p.fg_dark
    p.fg_float = p.fg
    extend(p, {error: p.red1, todo: p.blue, warning: p.yellow, info: p.blue2, hint: p.teal})
    var rainbow: list<string> = ['blue', 'yellow', 'green', 'teal', 'magenta', 'purple', 'orange', 'red']
    for i in range(len(rainbow))
        p['rainbow_' .. (i + 1)] = p[rainbow[i]]
    endfor
    for color in ['red', 'green', 'yellow', 'blue', 'magenta', 'cyan']
        p['ansi_' .. color] = p[color]
        p['ansi_' .. color .. '_bright'] = hsluv.Brighten(p[color])
    endfor
    p.ansi_black = p.black
    p.ansi_black_bright = p.terminal_black
    p.ansi_white = p.fg_dark
    p.ansi_white_bright = p.fg
    return p
enddef

export def Ansi(p: dict<string>): list<string>
    var result: list<string> = []
    for suffix in ['', '_bright']
        for color in ['black', 'red', 'green', 'yellow', 'blue', 'magenta', 'cyan', 'white']
            add(result, p['ansi_' .. color .. suffix])
        endfor
    endfor
    return result
enddef
