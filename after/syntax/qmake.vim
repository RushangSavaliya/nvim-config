" Lightweight qmake syntax highlighting (qmake has no supported Tree-sitter parser).
syntax case match

syntax keyword qmakeKeyword include load defineTest defineReplace export
syntax match qmakeConditional "\<\(win32\|unix\|macx\|linux\|android\|ios\|debug\|release\|qt\|qtHaveModule\)\ze\s*[:{]"
syntax match qmakeAssignment "[+*~-]\?="
syntax match qmakeVariable "\$\$[{(][^})]*[})]"
syntax match qmakeVariable "\$\$\[[^]]*]"
syntax match qmakeVariable "\$\$[A-Za-z_][A-Za-z0-9_]*"
syntax match qmakeVariable "\$\$([A-Za-z_][A-Za-z0-9_]*)"
syntax match qmakeFunction "\<\(absolute_path\|basename\|cat\|clean_path\|dirname\|escape_expand\|files\|find\|first\|join\|member\|prompt\|quote\|replace\|section\|size\|sort\|sprintf\|system\|unique\)\s*("me=e-1
syntax region qmakeString start=+"+ skip=+\\"+ end=+"+ contains=qmakeVariable
syntax region qmakeString start=+'+ skip=+\\'+ end=+'+ contains=qmakeVariable
syntax match qmakeComment "#.*$" contains=qmakeTodo
syntax keyword qmakeTodo TODO FIXME XXX NOTE contained
syntax match qmakeContinuation "\\$"

highlight default link qmakeKeyword Statement
highlight default link qmakeConditional Conditional
highlight default link qmakeAssignment Operator
highlight default link qmakeVariable Identifier
highlight default link qmakeFunction Function
highlight default link qmakeString String
highlight default link qmakeComment Comment
highlight default link qmakeTodo Todo
highlight default link qmakeContinuation Special
