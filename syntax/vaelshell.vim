" VaelShell (.vsh, .vash, .vshm) syntax highlighting for Neovim / Vim.
" Covers all VaelShell keywords, types, attributes, reserved globals,
" $variables, heredocs, strings/interpolations, comments,
" numbers/durations, operators, and CLI flags.

if exists("b:current_syntax")
  finish
endif

syn case match

" Shebang
syn match vshShebang "^\s*#!.*\bvsh\b"

" Comments
syn match vshComment "//.*$"
syn region vshCommentBlock start="/\*" end="\*/" contains=vshComment

" Heredocs: <<EOF, <<'EOF', <<"EOF", <<-EOF (delimiter line at line start)
syn region vshHeredocLiteral start="<<-\\='EOF'" end="^\\s*EOF\\s*$"
syn region vshHeredocLiteral start='<<-\="EOF"' end="^\\s*EOF\\s*$"
syn region vshHeredoc start="<<-\\=EOF\\>" end="^\\s*EOF\\s*$" contains=vshInterpolation,vshStringEscape,vshReservedGlobal,vshVariable

" Strings & interpolations
syn region vshStringSingle start="'" end="'" skip="\\'"
syn region vshStringDouble start='"' end='"' skip='\\"' contains=vshStringEscape,vshInterpolation
syn region vshStringTemplate start="`" end="`" skip="\\`" contains=vshStringEscape,vshInterpolation
syn match vshStringEscape contained "\\[ntr\"'`$\\e]\\|\\x[0-9A-Fa-f]\\{2\\}\\|\\u[0-9A-Fa-f]\\{4\\}"
syn region vshInterpolation start="\${" end="}" contains=TOP
syn region vshInterpolation start="\$\[" end="\]" contains=TOP
syn region vshInterpolation start="\$(" end=")" contains=TOP

" Attributes: @help, @example, @alias, @index, @in, @desc, @tab
syn match vshAttribute "@\(help\|example\|alias\|index\|in\|desc\|tab\)\>"

" Declarations: fn <name>, typedef <name>
syn match vshFunctionName "\v(fn)\s+\zs[A-Za-z_][A-Za-z0-9_-]*"
syn match vshTypeName "\v(typedef)\s+\zs[A-Za-z_][A-Za-z0-9_-]*"

" Builtin namespace and module import paths (std/*, win/*, linux/*, darwin/*)
syn match vshBuiltin "builtin:[A-Za-z_][A-Za-z0-9_-]*"
syn match vshModulePath "\v<(std|win|linux|darwin)/[A-Za-z_][A-Za-z0-9_-]*(/[A-Za-z_][A-Za-z0-9_-]*)*"

" Keywords
syn keyword vshDeclaration var let const fn typedef
syn keyword vshControl if else switch case default fallthrough match for in while break continue return try catch defer
syn keyword vshModuleKeyword import export unset module source

" Types
syn keyword vshType string long double bool binary duration datetime list record object slice secret result error any void semver block

" Boolean / null literals
syn keyword vshBoolean true false
syn keyword vshNull null undefined

" Reserved globals, then ordinary $variables
syn match vshReservedGlobal "\$\(env\|host\|globals\|args\|PWD\|CWD\|LAST_EXIT_CODE\|SCRIPT_DIR\|SCRIPT_FILE\|IS_INTERACTIVE\)\>"
syn match vshVariable "\$[A-Za-z_][A-Za-z0-9_]*"

" Durations, floats, hex and decimal integers (durations before plain integers)
syn match vshDuration "\b[0-9]\+\(ms\|s\|m\|h\)\b"
syn match vshFloat "\b[0-9]\+\.[0-9]\+\b"
syn match vshHex "\b0x[0-9A-Fa-f]\+\b"
syn match vshInteger "\b[0-9]\+\b"

" CLI flags
syn match vshFlagLong "\%(^\s*\|\s\)--[A-Za-z][A-Za-z0-9-]*"
syn match vshFlagShort "\%(^\s*\|\s\)-[A-Za-z]\b"

" Operators, pipes and redirects
syn match vshRedirect "2>&1\|1>&2\|&>>\|&>\|2>>\|2>\|<<<\|<<\|>>\|>\|<"
syn match vshAssignment ":=\|+=\|-="
syn match vshArrow "=>"
syn match vshRange "\.\.\.\|\.\.=\|\.\."
syn match vshLogical "&&\|||\|!"
syn match vshPipe "|"
syn match vshComparison "==\|!=\|<=\|>="
syn match vshOperator "[+\-*/%=?:]"

let b:current_syntax = "vaelshell"

hi def link vshShebang Comment
hi def link vshComment Comment
hi def link vshCommentBlock Comment
hi def link vshHeredocLiteral String
hi def link vshHeredoc String
hi def link vshStringSingle String
hi def link vshStringDouble String
hi def link vshStringTemplate String
hi def link vshStringEscape SpecialChar
hi def link vshInterpolation Special
hi def link vshAttribute Macro
hi def link vshFunctionName Function
hi def link vshTypeName Type
hi def link vshBuiltin Special
hi def link vshModulePath Special
hi def link vshDeclaration Keyword
hi def link vshControl Keyword
hi def link vshModuleKeyword Keyword
hi def link vshType Type
hi def link vshBoolean Boolean
hi def link vshNull Constant
hi def link vshReservedGlobal Identifier
hi def link vshVariable Identifier
hi def link vshDuration Number
hi def link vshFloat Float
hi def link vshHex Number
hi def link vshInteger Number
hi def link vshFlagLong Identifier
hi def link vshFlagShort Identifier
hi def link vshRedirect Keyword
hi def link vshAssignment Keyword
hi def link vshArrow Keyword
hi def link vshRange Keyword
hi def link vshLogical Keyword
hi def link vshPipe Keyword
hi def link vshComparison Keyword
hi def link vshOperator Keyword
