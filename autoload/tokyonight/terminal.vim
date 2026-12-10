vim9script
# Nearest xterm cube/gray or ANSI swatch, cached across highlight groups.
const ansi = ['000000', '800000', '008000', '808000', '000080', '800080', '008080', 'c0c0c0',
    '808080', 'ff0000', '00ff00', 'ffff00', '0000ff', 'ff00ff', '00ffff', 'ffffff']
const names = ['Black', 'DarkRed', 'DarkGreen', 'Brown', 'DarkBlue', 'DarkMagenta',
    'DarkCyan', 'LightGray', 'DarkGray', 'Red', 'Green', 'Yellow', 'Blue', 'Magenta', 'Cyan', 'White']
const levels = [0, 95, 135, 175, 215, 255]
var cache: dict<string> = {}

export def Index(hex: string): string
    if hex ==# 'NONE'
        return hex
    endif
    var basic = str2nr(&t_Co) < 256 || (has('win32') && !has('gui_running') && !&termguicolors)
    var key = string(basic) .. hex
    if has_key(cache, key)
        return cache[key]
    endif
    var rgb = mapnew([1, 3, 5], (_, i) => str2nr(strpart(hex, i, 2), 16))
    var best = 0
    var distance = 200000
    if basic
        for i in range(len(ansi))
            var delta = 0
            for channel in range(3)
                var d = rgb[channel] - str2nr(strpart(ansi[i], channel * 2, 2), 16)
                delta += d * d
            endfor
            if delta < distance
                best = i
                distance = delta
            endif
        endfor
    else
        var indices: list<number> = []
        distance = 0
        for value in rgb
            var idx = 0
            for i in range(1, 5)
                if abs(value - levels[i]) < abs(value - levels[idx])
                    idx = i
                endif
            endfor
            add(indices, idx)
            var d = value - levels[idx]
            distance += d * d
        endfor
        best = 16 + 36 * indices[0] + 6 * indices[1] + indices[2]
        for i in range(24)
            var gray = 8 + 10 * i
            var delta = 0
            for value in rgb
                var d = value - gray
                delta += d * d
            endfor
            if delta < distance
                best = 232 + i
                distance = delta
            endif
        endfor
    endif
    cache[key] = basic ? names[best] : string(best)
    return cache[key]
enddef
