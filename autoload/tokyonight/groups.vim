vim9script
# Adapted from folke/tokyonight.nvim 4.14.1 for mainline Vim.


import autoload "./palette.vim" as palette

export def Build(p: dict<string>, opt: dict<any>): dict<any>
    var groups: dict<any> = {}
    if get(opt.plugins, 'aerial', get(opt.plugins, 'all', true))
        # aerial
        extend(groups, {
            'AerialArrayIcon': 'LspKindArray',
            'AerialBooleanIcon': 'LspKindBoolean',
            'AerialClassIcon': 'LspKindClass',
            'AerialColorIcon': 'LspKindColor',
            'AerialConstantIcon': 'LspKindConstant',
            'AerialConstructorIcon': 'LspKindConstructor',
            'AerialEnumIcon': 'LspKindEnum',
            'AerialEnumMemberIcon': 'LspKindEnumMember',
            'AerialEventIcon': 'LspKindEvent',
            'AerialFieldIcon': 'LspKindField',
            'AerialFileIcon': 'LspKindFile',
            'AerialFolderIcon': 'LspKindFolder',
            'AerialFunctionIcon': 'LspKindFunction',
            'AerialGuide': {fg: p.fg_gutter},
            'AerialInterfaceIcon': 'LspKindInterface',
            'AerialKeyIcon': 'LspKindKey',
            'AerialKeywordIcon': 'LspKindKeyword',
            'AerialLine': 'LspInlayHint',
            'AerialMethodIcon': 'LspKindMethod',
            'AerialModuleIcon': 'LspKindModule',
            'AerialNamespaceIcon': 'LspKindNamespace',
            'AerialNormal': {bg: p.none, fg: p.fg},
            'AerialNullIcon': 'LspKindNull',
            'AerialNumberIcon': 'LspKindNumber',
            'AerialObjectIcon': 'LspKindObject',
            'AerialOperatorIcon': 'LspKindOperator',
            'AerialPackageIcon': 'LspKindPackage',
            'AerialPropertyIcon': 'LspKindProperty',
            'AerialReferenceIcon': 'LspKindReference',
            'AerialSnippetIcon': 'LspKindSnippet',
            'AerialStringIcon': 'LspKindString',
            'AerialStructIcon': 'LspKindStruct',
            'AerialTextIcon': 'LspKindText',
            'AerialTypeParameterIcon': 'LspKindTypeParameter',
            'AerialUnitIcon': 'LspKindUnit',
            'AerialValueIcon': 'LspKindValue',
            'AerialVariableIcon': 'LspKindVariable',
        })
    endif
    if get(opt.plugins, 'ale', get(opt.plugins, 'all', true))
        # ale
        extend(groups, {
            'ALEErrorSign': {fg: p.error},
            'ALEWarningSign': {fg: p.warning},
        })
    endif
    if get(opt.plugins, 'alpha', get(opt.plugins, 'all', true))
        # alpha
        extend(groups, {
            'AlphaButtons': {fg: p.cyan},
            'AlphaFooter': {fg: p.blue1},
            'AlphaHeader': {fg: p.blue},
            'AlphaHeaderLabel': {fg: p.orange},
            'AlphaShortcut': {fg: p.orange},
        })
    endif
    if get(opt.plugins, 'barbar', get(opt.plugins, 'all', true))
        # barbar
        extend(groups, {
            'BufferAlternate': {bg: p.fg_gutter, fg: p.fg},
            'BufferAlternateADDED': {bg: p.fg_gutter, fg: p.git_add},
            'BufferAlternateCHANGED': {bg: p.fg_gutter, fg: p.git_change},
            'BufferAlternateDELETED': {bg: p.fg_gutter, fg: p.git_delete},
            'BufferAlternateERROR': {bg: p.fg_gutter, fg: p.error},
            'BufferAlternateHINT': {bg: p.fg_gutter, fg: p.hint},
            'BufferAlternateINFO': {bg: p.fg_gutter, fg: p.info},
            'BufferAlternateIndex': {bg: p.fg_gutter, fg: p.info},
            'BufferAlternateMod': {bg: p.fg_gutter, fg: p.warning},
            'BufferAlternateSign': {bg: p.fg_gutter, fg: p.info},
            'BufferAlternateTarget': {bg: p.fg_gutter, fg: p.red},
            'BufferAlternateWARN': {bg: p.fg_gutter, fg: p.warning},
            'BufferCurrent': {bg: p.bg, fg: p.fg},
            'BufferCurrentADDED': {bg: p.bg, fg: p.git_add},
            'BufferCurrentCHANGED': {bg: p.bg, fg: p.git_change},
            'BufferCurrentDELETED': {bg: p.bg, fg: p.git_delete},
            'BufferCurrentERROR': {bg: p.bg, fg: p.error},
            'BufferCurrentHINT': {bg: p.bg, fg: p.hint},
            'BufferCurrentINFO': {bg: p.bg, fg: p.info},
            'BufferCurrentIndex': {bg: p.bg, fg: p.info},
            'BufferCurrentMod': {bg: p.bg, fg: p.warning},
            'BufferCurrentSign': {bg: p.bg, fg: p.bg},
            'BufferCurrentTarget': {bg: p.bg, fg: p.red},
            'BufferCurrentWARN': {bg: p.bg, fg: p.warning},
            'BufferInactive': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.dark5, 0.8, p.bg)},
            'BufferInactiveADDED': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.git_add, 0.8, p.bg)},
            'BufferInactiveCHANGED': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.git_change, 0.8, p.bg)},
            'BufferInactiveDELETED': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.git_delete, 0.8, p.bg)},
            'BufferInactiveERROR': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.error, 0.8, p.bg)},
            'BufferInactiveHINT': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.hint, 0.8, p.bg)},
            'BufferInactiveINFO': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.info, 0.8, p.bg)},
            'BufferInactiveIndex': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: p.dark5},
            'BufferInactiveMod': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.warning, 0.8, p.bg)},
            'BufferInactiveSign': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: p.bg},
            'BufferInactiveTarget': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: p.red},
            'BufferInactiveWARN': {bg: palette.Blend(p.bg_highlight, 0.4, p.bg), fg: palette.Blend(p.warning, 0.8, p.bg)},
            'BufferOffset': {bg: p.bg_statusline, fg: p.dark5},
            'BufferTabpageFill': {bg: palette.Blend(p.bg_highlight, 0.8, p.bg), fg: p.dark5},
            'BufferTabpages': {bg: p.bg_statusline, fg: p.none},
            'BufferVisible': {bg: p.bg_statusline, fg: p.fg},
            'BufferVisibleADDED': {bg: p.bg_statusline, fg: p.git_add},
            'BufferVisibleCHANGED': {bg: p.bg_statusline, fg: p.git_change},
            'BufferVisibleDELETED': {bg: p.bg_statusline, fg: p.git_delete},
            'BufferVisibleERROR': {bg: p.bg_statusline, fg: p.error},
            'BufferVisibleHINT': {bg: p.bg_statusline, fg: p.hint},
            'BufferVisibleINFO': {bg: p.bg_statusline, fg: p.info},
            'BufferVisibleIndex': {bg: p.bg_statusline, fg: p.info},
            'BufferVisibleMod': {bg: p.bg_statusline, fg: p.warning},
            'BufferVisibleSign': {bg: p.bg_statusline, fg: p.info},
            'BufferVisibleTarget': {bg: p.bg_statusline, fg: p.red},
            'BufferVisibleWARN': {bg: p.bg_statusline, fg: p.warning},
        })
    endif
    # base
    extend(groups, {
        'Bold': {bold: true, fg: p.fg},
        'Character': {fg: p.green},
        'ColorColumn': {bg: p.black},
        'Comment': {fg: p.comment, attrs: opt.comments},
        'ComplHint': {fg: p.terminal_black},
        'Conceal': {fg: p.dark5},
        'Constant': {fg: p.orange},
        'CurSearch': 'IncSearch',
        'Cursor': {bg: p.fg, fg: p.bg},
        'CursorColumn': {bg: p.bg_highlight},
        'CursorIM': {bg: p.fg, fg: p.bg},
        'CursorLine': {bg: p.bg_highlight},
        'CursorLineNr': {bold: true, fg: p.orange},
        'Debug': {fg: p.orange},
        'Delimiter': 'Special',
        'DiagnosticError': {fg: p.error},
        'DiagnosticHint': {fg: p.hint},
        'DiagnosticInfo': {fg: p.info},
        'DiagnosticUnderlineError': {sp: p.error, undercurl: true},
        'DiagnosticUnderlineHint': {sp: p.hint, undercurl: true},
        'DiagnosticUnderlineInfo': {sp: p.info, undercurl: true},
        'DiagnosticUnderlineWarn': {sp: p.warning, undercurl: true},
        'DiagnosticUnnecessary': {fg: p.terminal_black},
        'DiagnosticVirtualTextError': {bg: palette.Blend(p.error, 0.1, p.bg), fg: p.error},
        'DiagnosticVirtualTextHint': {bg: palette.Blend(p.hint, 0.1, p.bg), fg: p.hint},
        'DiagnosticVirtualTextInfo': {bg: palette.Blend(p.info, 0.1, p.bg), fg: p.info},
        'DiagnosticVirtualTextWarn': {bg: palette.Blend(p.warning, 0.1, p.bg), fg: p.warning},
        'DiagnosticWarn': {fg: p.warning},
        'DiffAdd': {bg: p.diff_add},
        'DiffChange': {bg: p.diff_change},
        'DiffDelete': {bg: p.diff_delete},
        'DiffText': {bg: p.diff_text},
        'Directory': {fg: p.blue},
        'EndOfBuffer': {fg: p.bg},
        'Error': {fg: p.error},
        'ErrorMsg': {fg: p.error},
        'FloatBorder': {bg: p.bg_float, fg: p.border_highlight},
        'FloatTitle': {bg: p.bg_float, fg: p.border_highlight},
        'FoldColumn': {bg: opt.transparent ? p.none : (p.bg), fg: p.comment},
        'Folded': {bg: p.fg_gutter, fg: p.blue},
        'Foo': {bg: p.magenta2, fg: p.fg},
        'Function': {fg: p.blue, attrs: opt.functions},
        'Identifier': {fg: p.magenta, attrs: opt.variables},
        'IncSearch': {bg: p.orange, fg: p.black},
        'Italic': {fg: p.fg, italic: true},
        'Keyword': {fg: p.cyan, attrs: opt.keywords},
        'LineNr': {fg: p.fg_gutter},
        'LineNrAbove': {fg: p.fg_gutter},
        'LineNrBelow': {fg: p.fg_gutter},
        'LspCodeLens': {fg: p.comment},
        'LspInfoBorder': {bg: p.bg_float, fg: p.border_highlight},
        'LspInlayHint': {bg: palette.Blend(p.blue7, 0.1, p.bg), fg: p.dark3},
        'LspReferenceRead': {bg: p.fg_gutter},
        'LspReferenceText': {bg: p.fg_gutter},
        'LspReferenceWrite': {bg: p.fg_gutter},
        'LspSignatureActiveParameter': {bg: palette.Blend(p.bg_visual, 0.4, p.bg), bold: true},
        'MatchParen': {bold: true, fg: p.orange},
        'ModeMsg': {bold: true, fg: p.fg_dark},
        'MoreMsg': {fg: p.blue},
        'MsgArea': {fg: p.fg_dark},
        'NonText': {fg: p.dark3},
        'Normal': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
        'NormalFloat': {bg: p.bg_float, fg: p.fg_float},
        'NormalNC': {bg: opt.transparent ? p.none : (opt.dim_inactive ? p.bg_dark : (p.bg)), fg: p.fg},
        'NormalSB': {bg: p.bg_sidebar, fg: p.fg_sidebar},
        'Operator': {fg: p.blue5},
        'Pmenu': {bg: p.bg_popup, fg: p.fg},
        'PmenuMatch': {bg: p.bg_popup, fg: p.blue1},
        'PmenuMatchSel': {bg: palette.Blend(p.fg_gutter, 0.8, p.bg), fg: p.blue1},
        'PmenuSbar': {bg: palette.Blend(p.bg_popup, 0.95, p.fg)},
        'PmenuSel': {bg: palette.Blend(p.fg_gutter, 0.8, p.bg)},
        'PmenuThumb': {bg: p.fg_gutter},
        'PreProc': {fg: p.cyan},
        'Question': {fg: p.blue},
        'QuickFixLine': {bg: p.bg_visual, bold: true},
        'Search': {bg: p.bg_search, fg: p.fg},
        'SignColumn': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg_gutter},
        'SignColumnSB': {bg: p.bg_sidebar, fg: p.fg_gutter},
        'Special': {fg: p.blue1},
        'SpecialKey': {fg: p.dark3},
        'SpellBad': {sp: p.error, undercurl: true},
        'SpellCap': {sp: p.warning, undercurl: true},
        'SpellLocal': {sp: p.info, undercurl: true},
        'SpellRare': {sp: p.hint, undercurl: true},
        'Statement': {fg: p.magenta},
        'StatusLine': {bg: p.bg_statusline, fg: p.fg_sidebar},
        'StatusLineNC': {bg: p.bg_statusline, fg: p.fg_gutter},
        'String': {fg: p.green},
        'Substitute': {bg: p.red, fg: p.black},
        'TabLine': opt.style ==# 'day' ? {bg: palette.Blend(p.bg, 0.88, '#000000'), fg: p.comment} : {bg: p.bg_statusline, fg: p.fg_gutter},
        'TabLineFill': {bg: opt.transparent ? p.none : (p.black)},
        'TabLineSel': opt.style ==# 'day' ? {bg: p.bg, fg: p.fg, bold: true} : {bg: p.blue, fg: p.black},
        'Title': {bold: true, fg: p.blue},
        'Todo': {bg: p.yellow, fg: p.bg},
        'Type': {fg: p.blue1},
        'Underlined': {underline: true},
        'VertSplit': {fg: p.border},
        'Visual': {bg: p.bg_visual},
        'VisualNOS': {bg: p.bg_visual},
        'WarningMsg': {fg: p.warning},
        'Whitespace': {fg: p.fg_gutter},
        'WildMenu': {bg: p.bg_visual},
        'WinBar': 'StatusLine',
        'WinBarNC': 'StatusLineNC',
        'WinSeparator': {bold: true, fg: p.border},
        'debugBreakpoint': {bg: palette.Blend(p.info, 0.1, p.bg), fg: p.info},
        'debugPC': {bg: p.bg_sidebar},
        'diffAdded': {bg: p.diff_add, fg: p.git_add},
        'diffChanged': {bg: p.diff_change, fg: p.git_change},
        'diffFile': {fg: p.blue},
        'diffIndexLine': {fg: p.magenta},
        'diffLine': {fg: p.comment},
        'diffNewFile': {bg: p.diff_add, fg: p.blue1},
        'diffOldFile': {bg: p.diff_delete, fg: p.blue1},
        'diffRemoved': {bg: p.diff_delete, fg: p.git_delete},
        'dosIniLabel': 'TokyoNightproperty',
        'healthError': {fg: p.error},
        'healthSuccess': {fg: p.green1},
        'healthWarning': {fg: p.warning},
        'helpCommand': {bg: p.terminal_black, fg: p.blue},
        'helpExample': {fg: p.comment},
        'htmlH1': {bold: true, fg: p.magenta},
        'htmlH2': {bold: true, fg: p.blue},
        'lCursor': {bg: p.fg, fg: p.bg},
        'qfFileName': {fg: p.blue},
        'qfLineNr': {fg: p.dark5},
    })
    if get(opt.plugins, 'blink', get(opt.plugins, 'all', true))
        # blink
        extend(groups, {
            'BlinkCmpDoc': {bg: p.bg_float, fg: p.fg},
            'BlinkCmpDocBorder': {bg: p.bg_float, fg: p.border_highlight},
            'BlinkCmpGhostText': {fg: p.terminal_black},
            'BlinkCmpKindArray': 'LspKindArray',
            'BlinkCmpKindBoolean': 'LspKindBoolean',
            'BlinkCmpKindClass': 'LspKindClass',
            'BlinkCmpKindCodeium': {bg: p.none, fg: p.teal},
            'BlinkCmpKindColor': 'LspKindColor',
            'BlinkCmpKindConstant': 'LspKindConstant',
            'BlinkCmpKindConstructor': 'LspKindConstructor',
            'BlinkCmpKindCopilot': {bg: p.none, fg: p.teal},
            'BlinkCmpKindDefault': {bg: p.none, fg: p.fg_dark},
            'BlinkCmpKindEnum': 'LspKindEnum',
            'BlinkCmpKindEnumMember': 'LspKindEnumMember',
            'BlinkCmpKindEvent': 'LspKindEvent',
            'BlinkCmpKindField': 'LspKindField',
            'BlinkCmpKindFile': 'LspKindFile',
            'BlinkCmpKindFolder': 'LspKindFolder',
            'BlinkCmpKindFunction': 'LspKindFunction',
            'BlinkCmpKindInterface': 'LspKindInterface',
            'BlinkCmpKindKey': 'LspKindKey',
            'BlinkCmpKindKeyword': 'LspKindKeyword',
            'BlinkCmpKindMethod': 'LspKindMethod',
            'BlinkCmpKindModule': 'LspKindModule',
            'BlinkCmpKindNamespace': 'LspKindNamespace',
            'BlinkCmpKindNull': 'LspKindNull',
            'BlinkCmpKindNumber': 'LspKindNumber',
            'BlinkCmpKindObject': 'LspKindObject',
            'BlinkCmpKindOperator': 'LspKindOperator',
            'BlinkCmpKindPackage': 'LspKindPackage',
            'BlinkCmpKindProperty': 'LspKindProperty',
            'BlinkCmpKindReference': 'LspKindReference',
            'BlinkCmpKindSnippet': 'LspKindSnippet',
            'BlinkCmpKindString': 'LspKindString',
            'BlinkCmpKindStruct': 'LspKindStruct',
            'BlinkCmpKindSupermaven': {bg: p.none, fg: p.teal},
            'BlinkCmpKindTabNine': {bg: p.none, fg: p.teal},
            'BlinkCmpKindText': 'LspKindText',
            'BlinkCmpKindTypeParameter': 'LspKindTypeParameter',
            'BlinkCmpKindUnit': 'LspKindUnit',
            'BlinkCmpKindValue': 'LspKindValue',
            'BlinkCmpKindVariable': 'LspKindVariable',
            'BlinkCmpLabel': {bg: p.none, fg: p.fg},
            'BlinkCmpLabelDeprecated': {bg: p.none, fg: p.fg_gutter, strikethrough: true},
            'BlinkCmpLabelMatch': {bg: p.none, fg: p.blue1},
            'BlinkCmpMenu': {bg: p.bg_float, fg: p.fg},
            'BlinkCmpMenuBorder': {bg: p.bg_float, fg: p.border_highlight},
            'BlinkCmpSignatureHelp': {bg: p.bg_float, fg: p.fg},
            'BlinkCmpSignatureHelpBorder': {bg: p.bg_float, fg: p.border_highlight},
        })
    endif
    if get(opt.plugins, 'bufferline', get(opt.plugins, 'all', true))
        # bufferline
        extend(groups, {
            'BufferLineIndicatorSelected': {fg: p.git_change},
        })
    endif
    if get(opt.plugins, 'cmp', get(opt.plugins, 'all', true))
        # cmp
        extend(groups, {
            'CmpDocumentation': {bg: p.bg_float, fg: p.fg},
            'CmpDocumentationBorder': {bg: p.bg_float, fg: p.border_highlight},
            'CmpGhostText': {fg: p.terminal_black},
            'CmpItemAbbr': {bg: p.none, fg: p.fg},
            'CmpItemAbbrDeprecated': {bg: p.none, fg: p.fg_gutter, strikethrough: true},
            'CmpItemAbbrMatch': {bg: p.none, fg: p.blue1},
            'CmpItemAbbrMatchFuzzy': {bg: p.none, fg: p.blue1},
            'CmpItemKindArray': 'LspKindArray',
            'CmpItemKindBoolean': 'LspKindBoolean',
            'CmpItemKindClass': 'LspKindClass',
            'CmpItemKindCodeium': {bg: p.none, fg: p.teal},
            'CmpItemKindColor': 'LspKindColor',
            'CmpItemKindConstant': 'LspKindConstant',
            'CmpItemKindConstructor': 'LspKindConstructor',
            'CmpItemKindCopilot': {bg: p.none, fg: p.teal},
            'CmpItemKindDefault': {bg: p.none, fg: p.fg_dark},
            'CmpItemKindEnum': 'LspKindEnum',
            'CmpItemKindEnumMember': 'LspKindEnumMember',
            'CmpItemKindEvent': 'LspKindEvent',
            'CmpItemKindField': 'LspKindField',
            'CmpItemKindFile': 'LspKindFile',
            'CmpItemKindFolder': 'LspKindFolder',
            'CmpItemKindFunction': 'LspKindFunction',
            'CmpItemKindInterface': 'LspKindInterface',
            'CmpItemKindKey': 'LspKindKey',
            'CmpItemKindKeyword': 'LspKindKeyword',
            'CmpItemKindMethod': 'LspKindMethod',
            'CmpItemKindModule': 'LspKindModule',
            'CmpItemKindNamespace': 'LspKindNamespace',
            'CmpItemKindNull': 'LspKindNull',
            'CmpItemKindNumber': 'LspKindNumber',
            'CmpItemKindObject': 'LspKindObject',
            'CmpItemKindOperator': 'LspKindOperator',
            'CmpItemKindPackage': 'LspKindPackage',
            'CmpItemKindProperty': 'LspKindProperty',
            'CmpItemKindReference': 'LspKindReference',
            'CmpItemKindSnippet': 'LspKindSnippet',
            'CmpItemKindString': 'LspKindString',
            'CmpItemKindStruct': 'LspKindStruct',
            'CmpItemKindSupermaven': {bg: p.none, fg: p.teal},
            'CmpItemKindTabNine': {bg: p.none, fg: p.teal},
            'CmpItemKindText': 'LspKindText',
            'CmpItemKindTypeParameter': 'LspKindTypeParameter',
            'CmpItemKindUnit': 'LspKindUnit',
            'CmpItemKindValue': 'LspKindValue',
            'CmpItemKindVariable': 'LspKindVariable',
            'CmpItemMenu': {bg: p.none, fg: p.comment},
        })
    endif
    if get(opt.plugins, 'codeium', get(opt.plugins, 'all', true))
        # codeium
        extend(groups, {
            'CodeiumSuggestion': {fg: p.terminal_black},
        })
    endif
    if get(opt.plugins, 'copilot', get(opt.plugins, 'all', true))
        # copilot
        extend(groups, {
            'CopilotAnnotation': {fg: p.terminal_black},
            'CopilotSuggestion': {fg: p.terminal_black},
        })
    endif
    if get(opt.plugins, 'dap', get(opt.plugins, 'all', true))
        # dap
        extend(groups, {
            'DapStoppedLine': {bg: palette.Blend(p.warning, 0.1, p.bg)},
        })
    endif
    if get(opt.plugins, 'dashboard', get(opt.plugins, 'all', true))
        # dashboard
        extend(groups, {
            'DashboardDesc': {fg: p.cyan},
            'DashboardFiles': {fg: p.blue},
            'DashboardFooter': {fg: p.blue1},
            'DashboardHeader': {fg: p.blue},
            'DashboardIcon': {fg: p.cyan},
            'DashboardKey': {fg: p.orange},
            'DashboardMruIcon': {fg: p.purple},
            'DashboardMruTitle': {fg: p.cyan},
            'DashboardProjectIcon': {fg: p.yellow},
            'DashboardProjectTitle': {fg: p.cyan},
            'DashboardProjectTitleIcon': {fg: p.orange},
            'DashboardShortCut': {fg: p.cyan},
            'DashboardShortCutIcon': {fg: p.magenta},
        })
    endif
    if get(opt.plugins, 'flash', get(opt.plugins, 'all', true))
        # flash
        extend(groups, {
            'FlashBackdrop': {fg: p.dark3},
            'FlashLabel': {bg: p.magenta2, bold: true, fg: p.fg},
        })
    endif
    if get(opt.plugins, 'fzf', get(opt.plugins, 'all', true))
        # fzf
        extend(groups, {
            'FzfLuaBorder': {bg: p.bg_float, fg: p.border_highlight},
            'FzfLuaCursor': 'IncSearch',
            'FzfLuaDirPart': {fg: p.fg_dark},
            'FzfLuaFilePart': 'FzfLuaFzfNormal',
            'FzfLuaFzfCursorLine': 'Visual',
            'FzfLuaFzfNormal': {fg: p.fg},
            'FzfLuaFzfPointer': {fg: p.magenta2},
            'FzfLuaFzfSeparator': {bg: p.bg_float, fg: p.orange},
            'FzfLuaHeaderBind': 'TokyoNightpunctuation_special',
            'FzfLuaHeaderText': 'Title',
            'FzfLuaNormal': {bg: p.bg_float, fg: p.fg},
            'FzfLuaPath': 'Directory',
            'FzfLuaPreviewTitle': {bg: p.bg_float, fg: p.border_highlight},
            'FzfLuaTitle': {bg: p.bg_float, fg: p.orange},
        })
    endif
    if get(opt.plugins, 'gitgutter', get(opt.plugins, 'all', true))
        # gitgutter
        extend(groups, {
            'GitGutterAdd': {fg: p.git_add},
            'GitGutterAddLineNr': {fg: p.git_add},
            'GitGutterChange': {fg: p.git_change},
            'GitGutterChangeLineNr': {fg: p.git_change},
            'GitGutterDelete': {fg: p.git_delete},
            'GitGutterDeleteLineNr': {fg: p.git_delete},
        })
    endif
    if get(opt.plugins, 'gitsigns', get(opt.plugins, 'all', true))
        # gitsigns
        extend(groups, {
            'GitSignsAdd': {fg: p.git_add},
            'GitSignsChange': {fg: p.git_change},
            'GitSignsDelete': {fg: p.git_delete},
        })
    endif
    if get(opt.plugins, 'glyph-palette', get(opt.plugins, 'all', true))
        # glyph-palette
        extend(groups, {
            'GlyphPalette1': {fg: p.red1},
            'GlyphPalette2': {fg: p.green},
            'GlyphPalette3': {fg: p.yellow},
            'GlyphPalette4': {fg: p.blue},
            'GlyphPalette6': {fg: p.green1},
            'GlyphPalette7': {fg: p.fg},
            'GlyphPalette9': {fg: p.red},
        })
    endif
    if get(opt.plugins, 'grug-far', get(opt.plugins, 'all', true))
        # grug-far
        extend(groups, {
            'GrugFarHelpHeader': {fg: p.comment},
            'GrugFarHelpHeaderKey': {fg: p.cyan},
            'GrugFarInputLabel': {fg: p.blue1},
            'GrugFarInputPlaceholder': {fg: p.dark3},
            'GrugFarResultsChangeIndicator': {fg: p.git_change},
            'GrugFarResultsHeader': {fg: p.orange},
            'GrugFarResultsLineColumn': {fg: p.dark3},
            'GrugFarResultsLineNo': {fg: p.dark3},
            'GrugFarResultsMatch': {bg: p.red, fg: p.black},
            'GrugFarResultsStats': {fg: p.blue},
        })
    endif
    if get(opt.plugins, 'headlines', get(opt.plugins, 'all', true))
        # headlines
        extend(groups, {
            'CodeBlock': {bg: p.bg_dark},
            'Headline': 'Headline1',
            'Headline1': {bg: palette.Blend(p.rainbow_1, 0.05, p.bg)},
            'Headline2': {bg: palette.Blend(p.rainbow_2, 0.05, p.bg)},
            'Headline3': {bg: palette.Blend(p.rainbow_3, 0.05, p.bg)},
            'Headline4': {bg: palette.Blend(p.rainbow_4, 0.05, p.bg)},
            'Headline5': {bg: palette.Blend(p.rainbow_5, 0.05, p.bg)},
            'Headline6': {bg: palette.Blend(p.rainbow_6, 0.05, p.bg)},
            'Headline7': {bg: palette.Blend(p.rainbow_7, 0.05, p.bg)},
            'Headline8': {bg: palette.Blend(p.rainbow_8, 0.05, p.bg)},
        })
    endif
    if get(opt.plugins, 'hop', get(opt.plugins, 'all', true))
        # hop
        extend(groups, {
            'HopNextKey': {bold: true, fg: p.magenta2},
            'HopNextKey1': {bold: true, fg: p.blue2},
            'HopNextKey2': {fg: palette.Blend(p.blue2, 0.6, p.bg)},
            'HopUnmatched': {fg: p.dark3},
        })
    endif
    if get(opt.plugins, 'illuminate', get(opt.plugins, 'all', true))
        # illuminate
        extend(groups, {
            'IlluminatedWordRead': {bg: p.fg_gutter},
            'IlluminatedWordText': {bg: p.fg_gutter},
            'IlluminatedWordWrite': {bg: p.fg_gutter},
            'illuminatedCurWord': {bg: p.fg_gutter},
            'illuminatedWord': {bg: p.fg_gutter},
        })
    endif
    if get(opt.plugins, 'indent-blankline', get(opt.plugins, 'all', true))
        # indent-blankline
        extend(groups, {
            'IblIndent': {fg: p.fg_gutter, nocombine: true},
            'IblScope': {fg: p.blue1, nocombine: true},
            'IndentBlanklineChar': {fg: p.fg_gutter, nocombine: true},
            'IndentBlanklineContextChar': {fg: p.blue1, nocombine: true},
        })
    endif
    if get(opt.plugins, 'indentmini', get(opt.plugins, 'all', true))
        # indentmini
        extend(groups, {
            'IndentLine': {fg: p.fg_gutter, nocombine: true},
            'IndentLineCurrent': {fg: p.blue1, nocombine: true},
        })
    endif
    # kinds
    extend(groups, {
        'LspKindArray': 'TokyoNightpunctuation_bracket',
        'LspKindBoolean': 'TokyoNightboolean',
        'LspKindClass': 'TokyoNighttype',
        'LspKindColor': 'Special',
        'LspKindConstant': 'TokyoNightconstant',
        'LspKindConstructor': 'TokyoNightconstructor',
        'LspKindEnum': 'TokyoNightlsp_type_enum',
        'LspKindEnumMember': 'TokyoNightlsp_type_enumMember',
        'LspKindEvent': 'Special',
        'LspKindField': 'TokyoNightvariable_member',
        'LspKindFile': 'Normal',
        'LspKindFolder': 'Directory',
        'LspKindFunction': 'TokyoNightfunction',
        'LspKindInterface': 'TokyoNightlsp_type_interface',
        'LspKindKey': 'TokyoNightvariable_member',
        'LspKindKeyword': 'TokyoNightlsp_type_keyword',
        'LspKindMethod': 'TokyoNightfunction_method',
        'LspKindModule': 'TokyoNightmodule',
        'LspKindNamespace': 'TokyoNightmodule',
        'LspKindNull': 'TokyoNightconstant_builtin',
        'LspKindNumber': 'TokyoNightnumber',
        'LspKindObject': 'TokyoNightconstant',
        'LspKindOperator': 'TokyoNightoperator',
        'LspKindPackage': 'TokyoNightmodule',
        'LspKindProperty': 'TokyoNightproperty',
        'LspKindReference': 'TokyoNightmarkup_link',
        'LspKindSnippet': 'Conceal',
        'LspKindString': 'TokyoNightstring',
        'LspKindStruct': 'TokyoNightlsp_type_struct',
        'LspKindText': 'TokyoNightmarkup',
        'LspKindTypeParameter': 'TokyoNightlsp_type_typeParameter',
        'LspKindUnit': 'TokyoNightlsp_type_struct',
        'LspKindValue': 'TokyoNightstring',
        'LspKindVariable': 'TokyoNightvariable',
    })
    if get(opt.plugins, 'lazy', get(opt.plugins, 'all', true))
        # lazy
        extend(groups, {
            'LazyProgressDone': {bold: true, fg: p.magenta2},
            'LazyProgressTodo': {bold: true, fg: p.fg_gutter},
        })
    endif
    if get(opt.plugins, 'leap', get(opt.plugins, 'all', true))
        # leap
        extend(groups, {
            'LeapBackdrop': {fg: p.dark3},
            'LeapLabel': {bold: true, fg: p.magenta2},
            'LeapMatch': {bg: p.magenta2, bold: true, fg: p.fg},
        })
    endif
    if get(opt.plugins, 'lspsaga', get(opt.plugins, 'all', true))
        # lspsaga
        extend(groups, {
            'DefinitionCount': {fg: p.purple},
            'DefinitionIcon': {fg: p.blue},
            'DiagnosticInformation': 'DiagnosticInfo',
            'DiagnosticWarning': 'DiagnosticWarn',
            'LspFloatWinBorder': {fg: p.border_highlight},
            'LspFloatWinNormal': {bg: p.bg_float},
            'LspSagaBorderTitle': {fg: p.cyan},
            'LspSagaCodeActionBorder': {fg: p.blue},
            'LspSagaCodeActionContent': {fg: p.purple},
            'LspSagaCodeActionTitle': {fg: p.blue1},
            'LspSagaDefPreviewBorder': {fg: p.green},
            'LspSagaFinderSelection': {fg: p.bg_visual},
            'LspSagaHoverBorder': {fg: p.blue},
            'LspSagaRenameBorder': {fg: p.green},
            'LspSagaSignatureHelpBorder': {fg: p.red},
            'ReferencesCount': {fg: p.purple},
            'ReferencesIcon': {fg: p.blue},
            'TargetWord': {fg: p.cyan},
        })
    endif
    if get(opt.plugins, 'mini_animate', get(opt.plugins, 'all', true))
        # mini_animate
        extend(groups, {
            'MiniAnimateCursor': {nocombine: true, reverse: true},
            'MiniAnimateNormalFloat': 'NormalFloat',
        })
    endif
    if get(opt.plugins, 'mini_clue', get(opt.plugins, 'all', true))
        # mini_clue
        extend(groups, {
            'MiniClueBorder': 'FloatBorder',
            'MiniClueDescGroup': 'DiagnosticFloatingWarn',
            'MiniClueDescSingle': 'NormalFloat',
            'MiniClueNextKey': 'DiagnosticFloatingHint',
            'MiniClueNextKeyWithPostkeys': 'DiagnosticFloatingError',
            'MiniClueSeparator': 'DiagnosticFloatingInfo',
            'MiniClueTitle': 'FloatTitle',
        })
    endif
    if get(opt.plugins, 'mini_completion', get(opt.plugins, 'all', true))
        # mini_completion
        extend(groups, {
            'MiniCompletionActiveParameter': {underline: true},
        })
    endif
    if get(opt.plugins, 'mini_cursorword', get(opt.plugins, 'all', true))
        # mini_cursorword
        extend(groups, {
            'MiniCursorword': {bg: p.fg_gutter},
            'MiniCursorwordCurrent': {bg: p.fg_gutter},
        })
    endif
    if get(opt.plugins, 'mini_deps', get(opt.plugins, 'all', true))
        # mini_deps
        extend(groups, {
            'MiniDepsChangeAdded': 'diffAdded',
            'MiniDepsChangeRemoved': 'diffRemoved',
            'MiniDepsHint': 'DiagnosticHint',
            'MiniDepsInfo': 'DiagnosticInfo',
            'MiniDepsMsgBreaking': 'DiagnosticWarn',
            'MiniDepsPlaceholder': 'Comment',
            'MiniDepsTitle': 'Title',
            'MiniDepsTitleError': {bg: p.git_delete, fg: p.black},
            'MiniDepsTitleSame': 'Comment',
            'MiniDepsTitleUpdate': {bg: p.git_add, fg: p.black},
        })
    endif
    if get(opt.plugins, 'mini_diff', get(opt.plugins, 'all', true))
        # mini_diff
        extend(groups, {
            'MiniDiffOverAdd': 'DiffAdd',
            'MiniDiffOverChange': 'DiffText',
            'MiniDiffOverContext': 'DiffChange',
            'MiniDiffOverDelete': 'DiffDelete',
            'MiniDiffSignAdd': {fg: p.git_add},
            'MiniDiffSignChange': {fg: p.git_change},
            'MiniDiffSignDelete': {fg: p.git_delete},
        })
    endif
    if get(opt.plugins, 'mini_files', get(opt.plugins, 'all', true))
        # mini_files
        extend(groups, {
            'MiniFilesBorder': 'FloatBorder',
            'MiniFilesBorderModified': 'DiagnosticFloatingWarn',
            'MiniFilesCursorLine': 'CursorLine',
            'MiniFilesDirectory': 'Directory',
            'MiniFilesFile': {fg: p.fg_float},
            'MiniFilesNormal': 'NormalFloat',
            'MiniFilesTitle': 'FloatTitle',
            'MiniFilesTitleFocused': {bg: p.bg_float, bold: true, fg: p.border_highlight},
        })
    endif
    if get(opt.plugins, 'mini_hipatterns', get(opt.plugins, 'all', true))
        # mini_hipatterns
        extend(groups, {
            'MiniHipatternsFixme': {bg: p.error, bold: true, fg: p.black},
            'MiniHipatternsHack': {bg: p.warning, bold: true, fg: p.black},
            'MiniHipatternsNote': {bg: p.hint, bold: true, fg: p.black},
            'MiniHipatternsTodo': {bg: p.info, bold: true, fg: p.black},
        })
    endif
    if get(opt.plugins, 'mini_icons', get(opt.plugins, 'all', true))
        # mini_icons
        extend(groups, {
            'MiniIconsAzure': {fg: p.info},
            'MiniIconsBlue': {fg: p.blue},
            'MiniIconsCyan': {fg: p.teal},
            'MiniIconsGreen': {fg: p.green},
            'MiniIconsGrey': {fg: p.fg},
            'MiniIconsOrange': {fg: p.orange},
            'MiniIconsPurple': {fg: p.purple},
            'MiniIconsRed': {fg: p.red},
            'MiniIconsYellow': {fg: p.yellow},
        })
    endif
    if get(opt.plugins, 'mini_indentscope', get(opt.plugins, 'all', true))
        # mini_indentscope
        extend(groups, {
            'MiniIndentscopePrefix': {nocombine: true},
            'MiniIndentscopeSymbol': {fg: p.blue1, nocombine: true},
        })
    endif
    if get(opt.plugins, 'mini_jump', get(opt.plugins, 'all', true))
        # mini_jump
        extend(groups, {
            'MiniJump': {bg: p.magenta2, fg: '#ffffff'},
            'MiniJump2dDim': 'Comment',
            'MiniJump2dSpot': {bold: true, fg: p.magenta2, nocombine: true},
            'MiniJump2dSpotAhead': {bg: p.bg_dark, fg: p.hint, nocombine: true},
            'MiniJump2dSpotUnique': {bold: true, fg: p.orange, nocombine: true},
        })
    endif
    if get(opt.plugins, 'mini_map', get(opt.plugins, 'all', true))
        # mini_map
        extend(groups, {
            'MiniMapNormal': 'NormalFloat',
            'MiniMapSymbolCount': 'Special',
            'MiniMapSymbolLine': 'Title',
            'MiniMapSymbolView': 'Delimiter',
        })
    endif
    if get(opt.plugins, 'mini_notify', get(opt.plugins, 'all', true))
        # mini_notify
        extend(groups, {
            'MiniNotifyBorder': 'FloatBorder',
            'MiniNotifyNormal': 'NormalFloat',
            'MiniNotifyTitle': 'FloatTitle',
        })
    endif
    if get(opt.plugins, 'mini_operators', get(opt.plugins, 'all', true))
        # mini_operators
        extend(groups, {
            'MiniOperatorsExchangeFrom': 'IncSearch',
        })
    endif
    if get(opt.plugins, 'mini_pick', get(opt.plugins, 'all', true))
        # mini_pick
        extend(groups, {
            'MiniPickBorder': 'FloatBorder',
            'MiniPickBorderBusy': 'DiagnosticFloatingWarn',
            'MiniPickBorderText': {bg: p.bg_float, fg: p.hint},
            'MiniPickHeader': 'DiagnosticFloatingHint',
            'MiniPickIconDirectory': 'Directory',
            'MiniPickIconFile': 'MiniPickNormal',
            'MiniPickMatchCurrent': 'CursorLine',
            'MiniPickMatchMarked': 'Visual',
            'MiniPickMatchRanges': 'DiagnosticFloatingHint',
            'MiniPickNormal': 'NormalFloat',
            'MiniPickPreviewLine': 'CursorLine',
            'MiniPickPreviewRegion': 'IncSearch',
            'MiniPickPrompt': {bg: p.bg_float, fg: p.info},
        })
    endif
    if get(opt.plugins, 'mini_starter', get(opt.plugins, 'all', true))
        # mini_starter
        extend(groups, {
            'MiniStarterCurrent': {nocombine: true},
            'MiniStarterFooter': {fg: p.yellow, italic: true},
            'MiniStarterHeader': {fg: p.blue},
            'MiniStarterInactive': {fg: p.comment, attrs: opt.comments},
            'MiniStarterItem': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'MiniStarterItemBullet': {fg: p.border_highlight},
            'MiniStarterItemPrefix': {fg: p.warning},
            'MiniStarterQuery': {fg: p.info},
            'MiniStarterSection': {fg: p.blue1},
        })
    endif
    if get(opt.plugins, 'mini_statusline', get(opt.plugins, 'all', true))
        # mini_statusline
        extend(groups, {
            'MiniStatuslineDevinfo': {bg: p.fg_gutter, fg: p.fg_dark},
            'MiniStatuslineFileinfo': {bg: p.fg_gutter, fg: p.fg_dark},
            'MiniStatuslineFilename': {bg: p.bg_highlight, fg: p.fg_dark},
            'MiniStatuslineInactive': {bg: p.bg_statusline, fg: p.blue},
            'MiniStatuslineModeCommand': {bg: p.yellow, bold: true, fg: p.black},
            'MiniStatuslineModeInsert': {bg: p.green, bold: true, fg: p.black},
            'MiniStatuslineModeNormal': {bg: p.blue, bold: true, fg: p.black},
            'MiniStatuslineModeOther': {bg: p.teal, bold: true, fg: p.black},
            'MiniStatuslineModeReplace': {bg: p.red, bold: true, fg: p.black},
            'MiniStatuslineModeVisual': {bg: p.magenta, bold: true, fg: p.black},
        })
    endif
    if get(opt.plugins, 'mini_surround', get(opt.plugins, 'all', true))
        # mini_surround
        extend(groups, {
            'MiniSurround': {bg: p.orange, fg: p.black},
        })
    endif
    if get(opt.plugins, 'mini_tabline', get(opt.plugins, 'all', true))
        # mini_tabline
        extend(groups, {
            'MiniTablineCurrent': {bg: p.fg_gutter, fg: p.fg},
            'MiniTablineFill': {bg: p.black},
            'MiniTablineHidden': {bg: p.bg_statusline, fg: p.dark5},
            'MiniTablineModifiedCurrent': {bg: p.fg_gutter, fg: p.warning},
            'MiniTablineModifiedHidden': {bg: p.bg_statusline, fg: palette.Blend(p.warning, 0.7, p.bg)},
            'MiniTablineModifiedVisible': {bg: p.bg_statusline, fg: p.warning},
            'MiniTablineTabpagesection': {bg: p.fg_gutter, fg: p.none},
            'MiniTablineVisible': {bg: p.bg_statusline, fg: p.fg},
        })
    endif
    if get(opt.plugins, 'mini_test', get(opt.plugins, 'all', true))
        # mini_test
        extend(groups, {
            'MiniTestEmphasis': {bold: true},
            'MiniTestFail': {bold: true, fg: p.red},
            'MiniTestPass': {bold: true, fg: p.green},
        })
    endif
    if get(opt.plugins, 'mini_trailspace', get(opt.plugins, 'all', true))
        # mini_trailspace
        extend(groups, {
            'MiniTrailspace': {bg: p.red},
        })
    endif
    if get(opt.plugins, 'navic', get(opt.plugins, 'all', true))
        # navic
        extend(groups, {
            'NavicIconsArray': 'LspKindArray',
            'NavicIconsBoolean': 'LspKindBoolean',
            'NavicIconsClass': 'LspKindClass',
            'NavicIconsColor': 'LspKindColor',
            'NavicIconsConstant': 'LspKindConstant',
            'NavicIconsConstructor': 'LspKindConstructor',
            'NavicIconsEnum': 'LspKindEnum',
            'NavicIconsEnumMember': 'LspKindEnumMember',
            'NavicIconsEvent': 'LspKindEvent',
            'NavicIconsField': 'LspKindField',
            'NavicIconsFile': 'LspKindFile',
            'NavicIconsFolder': 'LspKindFolder',
            'NavicIconsFunction': 'LspKindFunction',
            'NavicIconsInterface': 'LspKindInterface',
            'NavicIconsKey': 'LspKindKey',
            'NavicIconsKeyword': 'LspKindKeyword',
            'NavicIconsMethod': 'LspKindMethod',
            'NavicIconsModule': 'LspKindModule',
            'NavicIconsNamespace': 'LspKindNamespace',
            'NavicIconsNull': 'LspKindNull',
            'NavicIconsNumber': 'LspKindNumber',
            'NavicIconsObject': 'LspKindObject',
            'NavicIconsOperator': 'LspKindOperator',
            'NavicIconsPackage': 'LspKindPackage',
            'NavicIconsProperty': 'LspKindProperty',
            'NavicIconsReference': 'LspKindReference',
            'NavicIconsSnippet': 'LspKindSnippet',
            'NavicIconsString': 'LspKindString',
            'NavicIconsStruct': 'LspKindStruct',
            'NavicIconsText': 'LspKindText',
            'NavicIconsTypeParameter': 'LspKindTypeParameter',
            'NavicIconsUnit': 'LspKindUnit',
            'NavicIconsValue': 'LspKindValue',
            'NavicIconsVariable': 'LspKindVariable',
            'NavicSeparator': {bg: p.none, fg: p.fg},
            'NavicText': {bg: p.none, fg: p.fg},
        })
    endif
    if get(opt.plugins, 'neo-tree', get(opt.plugins, 'all', true))
        # neo-tree
        extend(groups, {
            'NeoTreeDimText': {fg: p.fg_gutter},
            'NeoTreeFileName': {fg: p.fg_sidebar},
            'NeoTreeGitModified': {fg: p.orange},
            'NeoTreeGitStaged': {fg: p.green1},
            'NeoTreeGitUntracked': {fg: p.magenta},
            'NeoTreeNormal': {bg: p.bg_sidebar, fg: p.fg_sidebar},
            'NeoTreeNormalNC': {bg: p.bg_sidebar, fg: p.fg_sidebar},
            'NeoTreeTabActive': {bg: p.bg_dark, bold: true, fg: p.blue},
            'NeoTreeTabInactive': {bg: opt.sidebars ==# 'transparent' ? p.none : (opt.style ==# 'day' ? palette.Blend(p.bg_sidebar, 0.8, p.blue) : (palette.Blend(p.bg_sidebar, 0.8, '#000000'))), fg: p.dark3},
            'NeoTreeTabSeparatorActive': {bg: p.bg_dark, fg: p.blue},
            'NeoTreeTabSeparatorInactive': {bg: opt.sidebars ==# 'transparent' ? p.none : (opt.style ==# 'day' ? palette.Blend(p.bg_sidebar, 0.8, p.blue) : (palette.Blend(p.bg_sidebar, 0.8, '#000000'))), fg: p.bg},
        })
    endif
    if get(opt.plugins, 'neogit', get(opt.plugins, 'all', true))
        # neogit
        extend(groups, {
            'NeogitBranch': {fg: p.magenta},
            'NeogitDiffAddHighlight': {bg: p.diff_add, fg: p.git_add},
            'NeogitDiffContextHighlight': {bg: palette.Blend(p.fg_gutter, 0.5, p.bg), fg: p.fg_dark},
            'NeogitDiffDeleteHighlight': {bg: p.diff_delete, fg: p.git_delete},
            'NeogitHunkHeader': {bg: p.bg_highlight, fg: p.fg},
            'NeogitHunkHeaderHighlight': {bg: p.fg_gutter, fg: p.blue},
            'NeogitRemote': {fg: p.purple},
        })
    endif
    if get(opt.plugins, 'neotest', get(opt.plugins, 'all', true))
        # neotest
        extend(groups, {
            'NeotestAdapterName': {bold: true, fg: p.purple},
            'NeotestBorder': {fg: p.blue},
            'NeotestDir': {fg: p.blue},
            'NeotestExpandMarker': {fg: p.fg_sidebar},
            'NeotestFailed': {fg: p.red},
            'NeotestFile': {fg: p.teal},
            'NeotestFocused': {fg: p.yellow},
            'NeotestIndent': {fg: p.fg_sidebar},
            'NeotestMarked': {fg: p.blue},
            'NeotestNamespace': {fg: p.green2},
            'NeotestPassed': {fg: p.green},
            'NeotestRunning': {fg: p.yellow},
            'NeotestSkipped': {fg: p.blue},
            'NeotestTarget': {fg: p.blue},
            'NeotestTest': {fg: p.fg_sidebar},
            'NeotestWinSelect': {fg: p.blue},
        })
    endif
    if get(opt.plugins, 'noice', get(opt.plugins, 'all', true))
        # noice
        extend(groups, {
            'NoiceCmdlineIconInput': {fg: p.yellow},
            'NoiceCmdlineIconLua': {fg: p.blue1},
            'NoiceCmdlinePopupBorderInput': {fg: p.yellow},
            'NoiceCmdlinePopupBorderLua': {fg: p.blue1},
            'NoiceCmdlinePopupTitleInput': {fg: p.yellow},
            'NoiceCmdlinePopupTitleLua': {fg: p.blue1},
            'NoiceCompletionItemKindArray': 'LspKindArray',
            'NoiceCompletionItemKindBoolean': 'LspKindBoolean',
            'NoiceCompletionItemKindClass': 'LspKindClass',
            'NoiceCompletionItemKindColor': 'LspKindColor',
            'NoiceCompletionItemKindConstant': 'LspKindConstant',
            'NoiceCompletionItemKindConstructor': 'LspKindConstructor',
            'NoiceCompletionItemKindDefault': {bg: p.none, fg: p.fg_dark},
            'NoiceCompletionItemKindEnum': 'LspKindEnum',
            'NoiceCompletionItemKindEnumMember': 'LspKindEnumMember',
            'NoiceCompletionItemKindEvent': 'LspKindEvent',
            'NoiceCompletionItemKindField': 'LspKindField',
            'NoiceCompletionItemKindFile': 'LspKindFile',
            'NoiceCompletionItemKindFolder': 'LspKindFolder',
            'NoiceCompletionItemKindFunction': 'LspKindFunction',
            'NoiceCompletionItemKindInterface': 'LspKindInterface',
            'NoiceCompletionItemKindKey': 'LspKindKey',
            'NoiceCompletionItemKindKeyword': 'LspKindKeyword',
            'NoiceCompletionItemKindMethod': 'LspKindMethod',
            'NoiceCompletionItemKindModule': 'LspKindModule',
            'NoiceCompletionItemKindNamespace': 'LspKindNamespace',
            'NoiceCompletionItemKindNull': 'LspKindNull',
            'NoiceCompletionItemKindNumber': 'LspKindNumber',
            'NoiceCompletionItemKindObject': 'LspKindObject',
            'NoiceCompletionItemKindOperator': 'LspKindOperator',
            'NoiceCompletionItemKindPackage': 'LspKindPackage',
            'NoiceCompletionItemKindProperty': 'LspKindProperty',
            'NoiceCompletionItemKindReference': 'LspKindReference',
            'NoiceCompletionItemKindSnippet': 'LspKindSnippet',
            'NoiceCompletionItemKindString': 'LspKindString',
            'NoiceCompletionItemKindStruct': 'LspKindStruct',
            'NoiceCompletionItemKindText': 'LspKindText',
            'NoiceCompletionItemKindTypeParameter': 'LspKindTypeParameter',
            'NoiceCompletionItemKindUnit': 'LspKindUnit',
            'NoiceCompletionItemKindValue': 'LspKindValue',
            'NoiceCompletionItemKindVariable': 'LspKindVariable',
        })
    endif
    if get(opt.plugins, 'notify', get(opt.plugins, 'all', true))
        # notify
        extend(groups, {
            'NotifyBackground': {bg: p.bg, fg: p.fg},
            'NotifyDEBUGBody': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'NotifyDEBUGBorder': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.comment, 0.3, p.bg)},
            'NotifyDEBUGIcon': {fg: p.comment},
            'NotifyDEBUGTitle': {fg: p.comment},
            'NotifyERRORBody': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'NotifyERRORBorder': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.error, 0.3, p.bg)},
            'NotifyERRORIcon': {fg: p.error},
            'NotifyERRORTitle': {fg: p.error},
            'NotifyINFOBody': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'NotifyINFOBorder': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.info, 0.3, p.bg)},
            'NotifyINFOIcon': {fg: p.info},
            'NotifyINFOTitle': {fg: p.info},
            'NotifyTRACEBody': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'NotifyTRACEBorder': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.purple, 0.3, p.bg)},
            'NotifyTRACEIcon': {fg: p.purple},
            'NotifyTRACETitle': {fg: p.purple},
            'NotifyWARNBody': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'NotifyWARNBorder': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.warning, 0.3, p.bg)},
            'NotifyWARNIcon': {fg: p.warning},
            'NotifyWARNTitle': {fg: p.warning},
        })
    endif
    if get(opt.plugins, 'nvim-tree', get(opt.plugins, 'all', true))
        # nvim-tree
        extend(groups, {
            'NvimTreeFolderIcon': {bg: p.none, fg: p.blue},
            'NvimTreeGitDeleted': {fg: p.git_delete},
            'NvimTreeGitDirty': {fg: p.git_change},
            'NvimTreeGitNew': {fg: p.git_add},
            'NvimTreeImageFile': {fg: p.fg_sidebar},
            'NvimTreeIndentMarker': {fg: p.fg_gutter},
            'NvimTreeNormal': {bg: p.bg_sidebar, fg: p.fg_sidebar},
            'NvimTreeNormalNC': {bg: p.bg_sidebar, fg: p.fg_sidebar},
            'NvimTreeOpenedFile': {bg: p.bg_highlight},
            'NvimTreeRootFolder': {bold: true, fg: p.blue},
            'NvimTreeSpecialFile': {fg: p.purple, underline: true},
            'NvimTreeSymlink': {fg: p.blue},
            'NvimTreeWinSeparator': {bg: p.bg_sidebar, fg: opt.sidebars ==# 'transparent' ? p.border : (p.bg_sidebar)},
        })
    endif
    if get(opt.plugins, 'octo', get(opt.plugins, 'all', true))
        # octo
        extend(groups, {
            'OctoDetailsLabel': {bold: true, fg: p.blue1},
            'OctoDetailsValue': 'TokyoNightvariable_member',
            'OctoDirty': {bold: true, fg: p.orange},
            'OctoIssueTitle': {bold: true, fg: p.purple},
            'OctoStateChangesRequested': 'DiagnosticVirtualTextWarn',
            'OctoStateClosed': 'DiagnosticVirtualTextError',
            'OctoStateMerged': {bg: palette.Blend(p.magenta, 0.1, p.bg), fg: p.magenta},
            'OctoStateOpen': 'DiagnosticVirtualTextHint',
            'OctoStatePending': 'DiagnosticVirtualTextWarn',
            'OctoStatusColumn': {fg: p.blue1},
        })
    endif
    if get(opt.plugins, 'rainbow', get(opt.plugins, 'all', true))
        # rainbow
        extend(groups, {
            'RainbowDelimiterBlue': {fg: p.blue},
            'RainbowDelimiterCyan': {fg: p.cyan},
            'RainbowDelimiterGreen': {fg: p.green},
            'RainbowDelimiterOrange': {fg: p.orange},
            'RainbowDelimiterRed': {fg: p.red},
            'RainbowDelimiterViolet': {fg: p.purple},
            'RainbowDelimiterYellow': {fg: p.yellow},
        })
    endif
    if get(opt.plugins, 'render-markdown', get(opt.plugins, 'all', true))
        # render-markdown
        extend(groups, {
            'RenderMarkdownBullet': {fg: p.orange},
            'RenderMarkdownCode': {bg: p.bg_dark},
            'RenderMarkdownCodeInline': 'TokyoNightmarkup_raw_markdown_inline',
            'RenderMarkdownDash': {fg: p.orange},
            'RenderMarkdownH1Bg': {bg: palette.Blend(p.rainbow_1, 0.1, p.bg)},
            'RenderMarkdownH1Fg': {bold: true, fg: p.rainbow_1},
            'RenderMarkdownH2Bg': {bg: palette.Blend(p.rainbow_2, 0.1, p.bg)},
            'RenderMarkdownH2Fg': {bold: true, fg: p.rainbow_2},
            'RenderMarkdownH3Bg': {bg: palette.Blend(p.rainbow_3, 0.1, p.bg)},
            'RenderMarkdownH3Fg': {bold: true, fg: p.rainbow_3},
            'RenderMarkdownH4Bg': {bg: palette.Blend(p.rainbow_4, 0.1, p.bg)},
            'RenderMarkdownH4Fg': {bold: true, fg: p.rainbow_4},
            'RenderMarkdownH5Bg': {bg: palette.Blend(p.rainbow_5, 0.1, p.bg)},
            'RenderMarkdownH5Fg': {bold: true, fg: p.rainbow_5},
            'RenderMarkdownH6Bg': {bg: palette.Blend(p.rainbow_6, 0.1, p.bg)},
            'RenderMarkdownH6Fg': {bold: true, fg: p.rainbow_6},
            'RenderMarkdownH7Bg': {bg: palette.Blend(p.rainbow_7, 0.1, p.bg)},
            'RenderMarkdownH7Fg': {bold: true, fg: p.rainbow_7},
            'RenderMarkdownH8Bg': {bg: palette.Blend(p.rainbow_8, 0.1, p.bg)},
            'RenderMarkdownH8Fg': {bold: true, fg: p.rainbow_8},
            'RenderMarkdownTableHead': {fg: p.red},
            'RenderMarkdownTableRow': {fg: p.orange},
        })
    endif
    if get(opt.plugins, 'scrollbar', get(opt.plugins, 'all', true))
        # scrollbar
        extend(groups, {
            'ScrollbarError': {bg: p.none, fg: p.error},
            'ScrollbarErrorHandle': {bg: p.bg_highlight, fg: p.error},
            'ScrollbarHandle': {bg: p.bg_highlight, fg: p.none},
            'ScrollbarHint': {bg: p.none, fg: p.hint},
            'ScrollbarHintHandle': {bg: p.bg_highlight, fg: p.hint},
            'ScrollbarInfo': {bg: p.none, fg: p.info},
            'ScrollbarInfoHandle': {bg: p.bg_highlight, fg: p.info},
            'ScrollbarMisc': {bg: p.none, fg: p.purple},
            'ScrollbarMiscHandle': {bg: p.bg_highlight, fg: p.purple},
            'ScrollbarSearch': {bg: p.none, fg: p.orange},
            'ScrollbarSearchHandle': {bg: p.bg_highlight, fg: p.orange},
            'ScrollbarWarn': {bg: p.none, fg: p.warning},
            'ScrollbarWarnHandle': {bg: p.bg_highlight, fg: p.warning},
        })
    endif
    # semantic_tokens
    extend(groups, {
        'TokyoNightlsp_type_boolean': 'TokyoNightboolean',
        'TokyoNightlsp_type_builtinType': 'TokyoNighttype_builtin',
        'TokyoNightlsp_type_comment': 'TokyoNightcomment',
        'TokyoNightlsp_type_decorator': 'TokyoNightattribute',
        'TokyoNightlsp_type_deriveHelper': 'TokyoNightattribute',
        'TokyoNightlsp_type_enum': 'TokyoNighttype',
        'TokyoNightlsp_type_enumMember': 'TokyoNightconstant',
        'TokyoNightlsp_type_escapeSequence': 'TokyoNightstring_escape',
        'TokyoNightlsp_type_formatSpecifier': 'TokyoNightmarkup_list',
        'TokyoNightlsp_type_generic': 'TokyoNightvariable',
        'TokyoNightlsp_type_interface': {fg: palette.Blend(p.blue1, 0.7, p.fg)},
        'TokyoNightlsp_type_keyword': 'TokyoNightkeyword',
        'TokyoNightlsp_type_lifetime': 'TokyoNightkeyword_storage',
        'TokyoNightlsp_type_namespace': 'TokyoNightmodule',
        'TokyoNightlsp_type_namespace_python': 'TokyoNightvariable',
        'TokyoNightlsp_type_number': 'TokyoNightnumber',
        'TokyoNightlsp_type_operator': 'TokyoNightoperator',
        'TokyoNightlsp_type_parameter': 'TokyoNightvariable_parameter',
        'TokyoNightlsp_type_property': 'TokyoNightproperty',
        'TokyoNightlsp_type_selfKeyword': 'TokyoNightvariable_builtin',
        'TokyoNightlsp_type_selfTypeKeyword': 'TokyoNightvariable_builtin',
        'TokyoNightlsp_type_string': 'TokyoNightstring',
        'TokyoNightlsp_type_typeAlias': 'TokyoNighttype_definition',
        'TokyoNightlsp_type_unresolvedReference': {sp: p.error, undercurl: true},
        'TokyoNightlsp_type_variable': {},
        'TokyoNightlsp_typemod_class_defaultLibrary': 'TokyoNighttype_builtin',
        'TokyoNightlsp_typemod_enum_defaultLibrary': 'TokyoNighttype_builtin',
        'TokyoNightlsp_typemod_enumMember_defaultLibrary': 'TokyoNightconstant_builtin',
        'TokyoNightlsp_typemod_function_defaultLibrary': 'TokyoNightfunction_builtin',
        'TokyoNightlsp_typemod_keyword_async': 'TokyoNightkeyword_coroutine',
        'TokyoNightlsp_typemod_keyword_injected': 'TokyoNightkeyword',
        'TokyoNightlsp_typemod_macro_defaultLibrary': 'TokyoNightfunction_builtin',
        'TokyoNightlsp_typemod_method_defaultLibrary': 'TokyoNightfunction_builtin',
        'TokyoNightlsp_typemod_operator_injected': 'TokyoNightoperator',
        'TokyoNightlsp_typemod_string_injected': 'TokyoNightstring',
        'TokyoNightlsp_typemod_struct_defaultLibrary': 'TokyoNighttype_builtin',
        'TokyoNightlsp_typemod_type_defaultLibrary': {fg: palette.Blend(p.blue1, 0.8, p.bg)},
        'TokyoNightlsp_typemod_typeAlias_defaultLibrary': {fg: palette.Blend(p.blue1, 0.8, p.bg)},
        'TokyoNightlsp_typemod_variable_callable': 'TokyoNightfunction',
        'TokyoNightlsp_typemod_variable_defaultLibrary': 'TokyoNightvariable_builtin',
        'TokyoNightlsp_typemod_variable_injected': 'TokyoNightvariable',
        'TokyoNightlsp_typemod_variable_static': 'TokyoNightconstant',
    })
    if get(opt.plugins, 'sidekick', get(opt.plugins, 'all', true))
        # sidekick
        extend(groups, {
            'SidekickDiffAdd': 'DiffAdd',
            'SidekickDiffContext': 'DiffChange',
            'SidekickDiffDelete': 'DiffDelete',
            'SidekickSignAdd': {fg: p.git_add},
            'SidekickSignChange': {fg: p.git_change},
            'SidekickSignDelete': {fg: p.git_delete},
        })
    endif
    if get(opt.plugins, 'snacks', get(opt.plugins, 'all', true))
        # snacks
        extend(groups, {
            'SnacksDashboardDesc': {fg: p.cyan},
            'SnacksDashboardDir': {fg: p.dark3},
            'SnacksDashboardFooter': {fg: p.blue1},
            'SnacksDashboardHeader': {fg: p.blue},
            'SnacksDashboardIcon': {fg: p.blue1},
            'SnacksDashboardKey': {fg: p.orange},
            'SnacksDashboardSpecial': {fg: p.purple},
            'SnacksDiffLabel': {bold: true, fg: p.blue1},
            'SnacksFooterDesc': 'SnacksProfilerBadgeInfo',
            'SnacksFooterKey': 'SnacksProfilerIconInfo',
            'SnacksGhDiffHeader': {bg: palette.Blend(p.blue1, 0.1, p.bg), fg: p.blue1},
            'SnacksGhLabel': {bold: true, fg: p.blue1},
            'SnacksIndent': {fg: p.fg_gutter, nocombine: true},
            'SnacksIndent1': {fg: p.rainbow_1, nocombine: true},
            'SnacksIndent2': {fg: p.rainbow_2, nocombine: true},
            'SnacksIndent3': {fg: p.rainbow_3, nocombine: true},
            'SnacksIndent4': {fg: p.rainbow_4, nocombine: true},
            'SnacksIndent5': {fg: p.rainbow_5, nocombine: true},
            'SnacksIndent6': {fg: p.rainbow_6, nocombine: true},
            'SnacksIndent7': {fg: p.rainbow_7, nocombine: true},
            'SnacksIndent8': {fg: p.rainbow_8, nocombine: true},
            'SnacksIndentScope': {fg: p.blue1, nocombine: true},
            'SnacksInputBorder': {fg: p.yellow},
            'SnacksInputIcon': {fg: p.blue1},
            'SnacksInputTitle': {fg: p.yellow},
            'SnacksNotifierBorderDebug': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.comment, 0.4, p.bg)},
            'SnacksNotifierBorderError': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.error, 0.4, p.bg)},
            'SnacksNotifierBorderInfo': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.info, 0.4, p.bg)},
            'SnacksNotifierBorderTrace': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.purple, 0.4, p.bg)},
            'SnacksNotifierBorderWarn': {bg: opt.transparent ? p.none : (p.bg), fg: palette.Blend(p.warning, 0.4, p.bg)},
            'SnacksNotifierDebug': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'SnacksNotifierError': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'SnacksNotifierIconDebug': {fg: p.comment},
            'SnacksNotifierIconError': {fg: p.error},
            'SnacksNotifierIconInfo': {fg: p.info},
            'SnacksNotifierIconTrace': {fg: p.purple},
            'SnacksNotifierIconWarn': {fg: p.warning},
            'SnacksNotifierInfo': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'SnacksNotifierTitleDebug': {fg: p.comment},
            'SnacksNotifierTitleError': {fg: p.error},
            'SnacksNotifierTitleInfo': {fg: p.info},
            'SnacksNotifierTitleTrace': {fg: p.purple},
            'SnacksNotifierTitleWarn': {fg: p.warning},
            'SnacksNotifierTrace': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'SnacksNotifierWarn': {bg: opt.transparent ? p.none : (p.bg), fg: p.fg},
            'SnacksPickerBoxTitle': {bg: p.bg_float, fg: p.orange},
            'SnacksPickerInputBorder': {bg: p.bg_float, fg: p.orange},
            'SnacksPickerInputTitle': {bg: p.bg_float, fg: p.orange},
            'SnacksPickerPickWin': {bg: p.bg_search, bold: true, fg: p.fg},
            'SnacksPickerPickWinCurrent': {bg: p.magenta2, bold: true, fg: p.fg},
            'SnacksPickerSelected': {fg: p.magenta2},
            'SnacksPickerToggle': 'SnacksProfilerBadgeInfo',
            'SnacksProfilerBadgeInfo': {bg: palette.Blend(p.blue1, 0.1, p.bg), fg: p.blue1},
            'SnacksProfilerBadgeTrace': {bg: palette.Blend(p.blue7, 0.1, p.bg), fg: p.dark3},
            'SnacksProfilerIconInfo': {bg: palette.Blend(p.blue1, 0.3, p.bg), fg: p.blue1},
            'SnacksProfilerIconTrace': {bg: palette.Blend(p.blue7, 0.3, p.bg), fg: p.dark3},
            'SnacksZenIcon': {fg: p.purple},
        })
    endif
    if get(opt.plugins, 'sneak', get(opt.plugins, 'all', true))
        # sneak
        extend(groups, {
            'Sneak': {bg: p.magenta, fg: p.bg_highlight},
            'SneakScope': {bg: p.bg_visual},
        })
    endif
    if get(opt.plugins, 'supermaven', get(opt.plugins, 'all', true))
        # supermaven
        extend(groups, {
            'SupermavenSuggestion': {fg: p.terminal_black},
        })
    endif
    if get(opt.plugins, 'telescope', get(opt.plugins, 'all', true))
        # telescope
        extend(groups, {
            'TelescopeBorder': {bg: p.bg_float, fg: p.border_highlight},
            'TelescopeNormal': {bg: p.bg_float, fg: p.fg},
            'TelescopePromptBorder': {bg: p.bg_float, fg: p.orange},
            'TelescopePromptTitle': {bg: p.bg_float, fg: p.orange},
            'TelescopeResultsComment': {fg: p.dark3},
        })
    endif
    # treesitter
    extend(groups, {
        'TokyoNightannotation': 'PreProc',
        'TokyoNightattribute': 'PreProc',
        'TokyoNightboolean': 'Boolean',
        'TokyoNightcharacter': 'Character',
        'TokyoNightcharacter_printf': 'SpecialChar',
        'TokyoNightcharacter_special': 'SpecialChar',
        'TokyoNightcomment': 'Comment',
        'TokyoNightcomment_error': {fg: p.error},
        'TokyoNightcomment_hint': {fg: p.hint},
        'TokyoNightcomment_info': {fg: p.info},
        'TokyoNightcomment_note': {fg: p.hint},
        'TokyoNightcomment_todo': {fg: p.todo},
        'TokyoNightcomment_warning': {fg: p.warning},
        'TokyoNightconstant': 'Constant',
        'TokyoNightconstant_builtin': 'Special',
        'TokyoNightconstant_macro': 'Define',
        'TokyoNightconstructor': {fg: p.magenta},
        'TokyoNightconstructor_tsx': {fg: p.blue1},
        'TokyoNightdiff_delta': 'DiffChange',
        'TokyoNightdiff_minus': 'DiffDelete',
        'TokyoNightdiff_plus': 'DiffAdd',
        'TokyoNightfunction': 'Function',
        'TokyoNightfunction_builtin': 'Special',
        'TokyoNightfunction_call': 'TokyoNightfunction',
        'TokyoNightfunction_macro': 'Macro',
        'TokyoNightfunction_method': 'Function',
        'TokyoNightfunction_method_call': 'TokyoNightfunction_method',
        'TokyoNightkeyword': {fg: p.purple, attrs: opt.keywords},
        'TokyoNightkeyword_conditional': 'Conditional',
        'TokyoNightkeyword_coroutine': 'TokyoNightkeyword',
        'TokyoNightkeyword_debug': 'Debug',
        'TokyoNightkeyword_directive': 'PreProc',
        'TokyoNightkeyword_directive_define': 'Define',
        'TokyoNightkeyword_exception': 'Exception',
        'TokyoNightkeyword_function': {fg: p.magenta, attrs: opt.functions},
        'TokyoNightkeyword_import': 'Include',
        'TokyoNightkeyword_operator': 'TokyoNightoperator',
        'TokyoNightkeyword_repeat': 'Repeat',
        'TokyoNightkeyword_return': 'TokyoNightkeyword',
        'TokyoNightkeyword_storage': 'StorageClass',
        'TokyoNightlabel': {fg: p.blue},
        'TokyoNightmarkup': 'TokyoNightnone',
        'TokyoNightmarkup_emphasis': {italic: true},
        'TokyoNightmarkup_environment': 'Macro',
        'TokyoNightmarkup_environment_name': 'Type',
        'TokyoNightmarkup_heading': 'Title',
        'TokyoNightmarkup_heading_1_markdown': {bg: palette.Blend(p.rainbow_1, 0.1, p.bg), bold: true, fg: p.rainbow_1},
        'TokyoNightmarkup_heading_2_markdown': {bg: palette.Blend(p.rainbow_2, 0.1, p.bg), bold: true, fg: p.rainbow_2},
        'TokyoNightmarkup_heading_3_markdown': {bg: palette.Blend(p.rainbow_3, 0.1, p.bg), bold: true, fg: p.rainbow_3},
        'TokyoNightmarkup_heading_4_markdown': {bg: palette.Blend(p.rainbow_4, 0.1, p.bg), bold: true, fg: p.rainbow_4},
        'TokyoNightmarkup_heading_5_markdown': {bg: palette.Blend(p.rainbow_5, 0.1, p.bg), bold: true, fg: p.rainbow_5},
        'TokyoNightmarkup_heading_6_markdown': {bg: palette.Blend(p.rainbow_6, 0.1, p.bg), bold: true, fg: p.rainbow_6},
        'TokyoNightmarkup_heading_7_markdown': {bg: palette.Blend(p.rainbow_7, 0.1, p.bg), bold: true, fg: p.rainbow_7},
        'TokyoNightmarkup_heading_8_markdown': {bg: palette.Blend(p.rainbow_8, 0.1, p.bg), bold: true, fg: p.rainbow_8},
        'TokyoNightmarkup_italic': {italic: true},
        'TokyoNightmarkup_link': {fg: p.teal},
        'TokyoNightmarkup_link_label': 'SpecialChar',
        'TokyoNightmarkup_link_label_symbol': 'Identifier',
        'TokyoNightmarkup_link_url': 'Underlined',
        'TokyoNightmarkup_list': {fg: p.blue5},
        'TokyoNightmarkup_list_checked': {fg: p.green1},
        'TokyoNightmarkup_list_markdown': {bold: true, fg: p.orange},
        'TokyoNightmarkup_list_unchecked': {fg: p.blue},
        'TokyoNightmarkup_math': 'Special',
        'TokyoNightmarkup_raw': 'String',
        'TokyoNightmarkup_raw_markdown_inline': {bg: p.terminal_black, fg: p.blue},
        'TokyoNightmarkup_strikethrough': {strikethrough: true},
        'TokyoNightmarkup_strong': {bold: true},
        'TokyoNightmarkup_underline': {underline: true},
        'TokyoNightmodule': 'Include',
        'TokyoNightmodule_builtin': {fg: p.red},
        'TokyoNightnamespace_builtin': 'TokyoNightvariable_builtin',
        'TokyoNightnone': {},
        'TokyoNightnumber': 'Number',
        'TokyoNightnumber_float': 'Float',
        'TokyoNightoperator': {fg: p.blue5},
        'TokyoNightproperty': {fg: p.green1},
        'TokyoNightpunctuation_bracket': {fg: p.fg_dark},
        'TokyoNightpunctuation_delimiter': {fg: p.blue5},
        'TokyoNightpunctuation_special': {fg: p.blue5},
        'TokyoNightpunctuation_special_markdown': {fg: p.orange},
        'TokyoNightstring': 'String',
        'TokyoNightstring_documentation': {fg: p.yellow},
        'TokyoNightstring_escape': {fg: p.magenta},
        'TokyoNightstring_regexp': {fg: p.blue6},
        'TokyoNighttag': 'Label',
        'TokyoNighttag_attribute': 'TokyoNightproperty',
        'TokyoNighttag_delimiter': 'Delimiter',
        'TokyoNighttag_delimiter_tsx': {fg: palette.Blend(p.blue, 0.7, p.bg)},
        'TokyoNighttag_javascript': {fg: p.red},
        'TokyoNighttag_tsx': {fg: p.red},
        'TokyoNighttype': 'Type',
        'TokyoNighttype_builtin': {fg: palette.Blend(p.blue1, 0.8, p.bg)},
        'TokyoNighttype_definition': 'Typedef',
        'TokyoNighttype_qualifier': 'TokyoNightkeyword',
        'TokyoNightvariable': {fg: p.fg, attrs: opt.variables},
        'TokyoNightvariable_builtin': {fg: p.red},
        'TokyoNightvariable_member': {fg: p.green1},
        'TokyoNightvariable_parameter': {fg: p.yellow},
        'TokyoNightvariable_parameter_builtin': {fg: palette.Blend(p.yellow, 0.8, p.fg)},
    })
    if get(opt.plugins, 'treesitter-context', get(opt.plugins, 'all', true))
        # treesitter-context
        extend(groups, {
            'TreesitterContext': {bg: palette.Blend(p.fg_gutter, 0.8, p.bg)},
        })
    endif
    if get(opt.plugins, 'trouble', get(opt.plugins, 'all', true))
        # trouble
        extend(groups, {
            'TroubleCount': {bg: p.fg_gutter, fg: p.magenta},
            'TroubleNormal': {bg: p.bg_sidebar, fg: p.fg},
            'TroubleText': {fg: p.fg_dark},
        })
    endif
    if get(opt.plugins, 'vimwiki', get(opt.plugins, 'all', true))
        # vimwiki
        extend(groups, {
            'VimwikiHR': {bg: p.none, fg: p.yellow},
            'VimwikiHeader1': {bg: p.none, bold: true, fg: p.rainbow_1},
            'VimwikiHeader2': {bg: p.none, bold: true, fg: p.rainbow_2},
            'VimwikiHeader3': {bg: p.none, bold: true, fg: p.rainbow_3},
            'VimwikiHeader4': {bg: p.none, bold: true, fg: p.rainbow_4},
            'VimwikiHeader5': {bg: p.none, bold: true, fg: p.rainbow_5},
            'VimwikiHeader6': {bg: p.none, bold: true, fg: p.rainbow_6},
            'VimwikiHeader7': {bg: p.none, bold: true, fg: p.rainbow_7},
            'VimwikiHeader8': {bg: p.none, bold: true, fg: p.rainbow_8},
            'VimwikiHeaderChar': {bg: p.none, fg: p.yellow},
            'VimwikiLink': {bg: p.none, fg: p.blue},
            'VimwikiList': {bg: p.none, fg: p.orange},
            'VimwikiMarkers': {bg: p.none, fg: p.blue},
            'VimwikiTag': {bg: p.none, fg: p.green},
        })
    endif
    if get(opt.plugins, 'which-key', get(opt.plugins, 'all', true))
        # which-key
        extend(groups, {
            'WhichKey': {fg: p.cyan},
            'WhichKeyDesc': {fg: p.magenta},
            'WhichKeyGroup': {fg: p.blue},
            'WhichKeyNormal': {bg: p.bg_sidebar},
            'WhichKeySeparator': {fg: p.comment},
            'WhichKeyValue': {fg: p.dark5},
        })
    endif
    if get(opt.plugins, 'yanky', get(opt.plugins, 'all', true))
        # yanky
        extend(groups, {
            'YankyPut': 'Search',
            'YankyYanked': 'IncSearch',
        })
    endif
    return groups
enddef
