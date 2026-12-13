vim9script
# Vim9 adaptation of the HSLuv conversion by Alexei Boronine (2019).
# See LICENSE-HSLuv for the MIT license.

const from_xyz = [
    [3.240969941904521, -1.537383177570093, -0.498610760293],
    [-0.96924363628087, 1.87596750150772, 0.041555057407175],
    [0.055630079696993, -0.20397695888897, 1.056971514242878]]
const to_xyz = [
    [0.41239079926595, 0.35758433938387, 0.18048078840183],
    [0.21263900587151, 0.71516867876775, 0.072192315360733],
    [0.019330818715591, 0.11919477979462, 0.95053215224966]]
const kappa = 903.2962962
const epsilon = 0.0088564516
const ref_u = 0.19783000664283
const ref_v = 0.46831999493879

def Dot(row: list<float>, vec: list<float>): float
    return row[0] * vec[0] + row[1] * vec[1] + row[2] * vec[2]
enddef

# Distance from neutral gray to the sRGB gamut boundary at this hue (radians).
def MaxChroma(light: float, hue: float): float
    var sub: float = pow(light + 16, 3) / 1560896
    if sub <= epsilon
        sub = light / kappa
    endif
    var nearest: float = 1.0e20
    for m in from_xyz
        for t in [0, 1]
            var top1: float = (284517 * m[0] - 94839 * m[2]) * sub
            var top2: float = (838422 * m[2] + 769860 * m[1] + 731718 * m[0]) * light * sub - 769860 * t * light
            var bottom: float = (632260 * m[2] - 126452 * m[1]) * sub + 126452 * t
            var distance: float = top2 / (bottom * sin(hue) - top1 * cos(hue))
            if distance >= 0 && distance < nearest
                nearest = distance
            endif
        endfor
    endfor
    return nearest
enddef

def ToHsl(hex: string): list<float>
    var rgb: list<float> = []
    for i in [1, 3, 5]
        var x: float = str2nr(strpart(hex, i, 2), 16) / 255.0
        add(rgb, x > 0.04045 ? pow((x + 0.055) / 1.055, 2.4) : x / 12.92)
    endfor
    var x: float = Dot(to_xyz[0], rgb)
    var y: float = Dot(to_xyz[1], rgb)
    var z: float = Dot(to_xyz[2], rgb)
    var light: float = y <= epsilon ? y * kappa : 116 * pow(y, 1.0 / 3) - 16
    if light < 1.0e-8 || light > 99.9999999
        return [0.0, 0.0, light]
    endif
    var sum: float = x + 15 * y + 3 * z
    var u: float = 13 * light * (4 * x / sum - ref_u)
    var v: float = 13 * light * (9 * y / sum - ref_v)
    var chroma: float = sqrt(u * u + v * v)
    var hue: float = chroma < 1.0e-8 ? 0.0 : atan2(v, u)
    return [hue, chroma * 100 / MaxChroma(light, hue), light]
enddef

def FromHsl(hue: float, sat: float, light: float): string
    if light < 1.0e-8
        return '#000000'
    elseif light > 99.9999999
        return '#ffffff'
    endif
    var chroma: float = MaxChroma(light, hue) * sat / 100
    var u: float = chroma * cos(hue) / (13 * light) + ref_u
    var v: float = chroma * sin(hue) / (13 * light) + ref_v
    var y: float = light <= 8 ? light / kappa : pow((light + 16) / 116, 3)
    var x: float = 9 * y * u / (4 * v)
    var xyz: list<float> = [x, y, (9 * y - 15 * v * y - v * x) / (3 * v)]
    var hex: string = '#'
    for matrix_row in from_xyz
        var c: float = Dot(matrix_row, xyz)
        var srgb: float = c <= 0.0031308 ? 12.92 * c : 1.055 * pow(c, 1.0 / 2.4) - 0.055
        hex ..= printf('%02x', max([0, min([255, float2nr(floor(srgb * 255 + 0.5))])]))
    endfor
    return hex
enddef

export def Invert(hex: string, brightness: float): string
    var hsl: list<float> = ToHsl(hex)
    var light: float = 100 - hsl[2]
    if light < 40
        light += (100 - light) * brightness
    endif
    return FromHsl(hsl[0], hsl[1], light)
enddef

export def Brighten(hex: string): string
    var hsl: list<float> = ToHsl(hex)
    return FromHsl(hsl[0], hsl[1] >= 80 ? 100.0 : hsl[1] + 20, hsl[2] >= 95 ? 100.0 : hsl[2] + 5)
enddef
