"""Run with Python 3 and a mainline Vim executable. No upstream checkout is needed."""
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
from uuid import uuid4

ROOT = Path(__file__).resolve().parents[1]
# SHA-256 of the sorted group names, RGB colors, attributes, link targets and
# 16 ANSI swatches exported by folke/tokyonight.nvim at d8e9ca64.
EXPECTED = {
    "night": "bd4b4f1f8c58eac1fa261db9cacd45ac0c025feb03fa0e3e72267254bfadb579",
    "storm": "4ecaa32fbe6dfe1d9a0112188975d3aee2a1223daab9ac95b4f678613e9d8269",
    "moon": "f9d3601817267d527488376f0a778f4523e269824139ec63b2e901cfa7a3a322",
    "day": "626b658403d7e97cb7d66186d560fbc13f5f21ce5a2c2c3fcfca0fb0d4f16f00",
    "custom": "958cedf692b97f466051d87ef858be3fedbe310121a1a6a535adc17a0040c090"
}

def digest(rows, ansi):
    data = json.dumps([sorted(rows), ansi], separators=(",", ":"))
    return hashlib.sha256(data.encode()).hexdigest()

def restore_upstream_tabline(actual, palette):
    """Day draws editor-style tabs. Check them, then undo them for the digest."""
    tab, selected = actual["tabline"], actual["tablinesel"]
    inactive = "#" + "".join(f"{int(int(palette['bg'][i:i + 2], 16) * 0.88 + 0.5):02x}" for i in (1, 3, 5))
    assert (tab["guifg"].lower(), tab["guibg"].lower()) == (palette["comment"], inactive)
    assert (selected["guifg"].lower(), selected["guibg"].lower()) == (palette["fg"], palette["bg"])
    assert selected["gui"] == {"bold": True}
    tab.update(guifg=palette["fg_gutter"], guibg=palette["bg_statusline"])
    selected.update(guifg=palette["black"], guibg=palette["blue"], gui={})

def check(vim):
    source = (ROOT / "autoload/tokyonight/groups.vim").read_text()
    names = re.findall(r"^\s+'(\w+)': ", source, re.M)
    assert len(names) == len(set(names)) == 1005
    directory = Path(tempfile.gettempdir()) / ("tokyonight-" + uuid4().hex)
    directory.mkdir()
    script = directory / "check.vim"
    script.write_text("""set nocompatible
execute 'set runtimepath^=' .. fnameescape($TN_ROOT)
syntax enable
try
    runtime autoload/lightline/colorscheme/tokyonight.vim
    for style in ['night', 'storm', 'moon', 'day', 'custom']
        if style ==# 'custom'
            let g:tokyonight_options = {'light_style': 'moon', 'day_brightness': 0.65, 'dim_inactive': v:true, 'transparent': v:true, 'comments': 'bold', 'keywords': '', 'functions': 'italic', 'sidebars': 'transparent', 'floats': 'normal'}
        endif
        let variant = style ==# 'custom' ? 'day' : style
        execute 'colorscheme tokyonight-' .. variant
        call assert_equal('tokyonight-' .. variant, g:colors_name)
        call assert_equal(tokyonight#Colors(variant).blue, g:lightline#colorscheme#tokyonight#palette.normal.left[0][1])
        call assert_equal(variant ==# 'day' ? 'light' : 'dark', &background)
        call writefile([json_encode([hlget(), g:terminal_ansi_colors, tokyonight#Colors(variant)])], $TN_OUT .. '/' .. style)
    endfor
    split
    wincmd p
    call assert_equal('NormalNC', getwinvar(winnr('#'), '&wincolor'))
    unlet g:tokyonight_options
    colorscheme tokyonight-night
    call assert_equal('', getwinvar(winnr('#'), '&wincolor'))
    let g:tokyonight_options = {'style': 'storm', 'plugins': {'all': v:false}, 'highlights': {'Comment': {'fg': '#abcdef'}}}
    colorscheme tokyonight
    call assert_equal('tokyonight-storm', g:colors_name)
    call assert_equal('#abcdef', hlget('Comment')[0].guifg)
    call assert_true(get(hlget('GitGutterAdd')[0], 'cleared', 0))
    if !empty(v:errors) | throw join(v:errors, "\\n") | endif
catch
    call writefile([v:throwpoint, v:exception], $TN_OUT .. '/error')
    cquit 1
endtry
qa!
""", encoding="utf-8")
    try:
        proc = subprocess.run([vim, "-Nu", "NONE", "-U", "NONE", "-i", "NONE", "-n", "-es",
                               "-S", str(script)], env=dict(os.environ, TN_ROOT=ROOT.as_posix(),
                               TN_OUT=directory.as_posix()), timeout=60)
        if proc.returncode:
            error = directory / "error"
            raise RuntimeError(error.read_text() if error.exists() else proc.returncode)
        for style, expected in EXPECTED.items():
            groups, ansi, palette = json.loads((directory / style).read_text())
            actual = {g["name"].lower(): g for g in groups}
            if style in ("day", "custom"):
                restore_upstream_tabline(actual, palette)
            rows = []
            for name in names:
                g = actual[name.lower()]
                rows.append([name, g.get("linksto", "").lower(), *[g.get("gui" + k, "NONE").lower()
                             for k in ("fg", "bg", "sp")], sorted(g.get("gui", {}))])
            assert digest(rows, ansi) == expected, style + " differs from upstream"
            print(f"{style}: {len(rows)} groups and 16 terminal colors match upstream")
    finally:
        for file in directory.iterdir():
            file.unlink()
        directory.rmdir()

if __name__ == "__main__":
    check(sys.argv[1] if len(sys.argv) > 1 else "vim")
