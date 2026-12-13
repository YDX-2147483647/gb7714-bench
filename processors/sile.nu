#!/usr/bin/env -S nu --stdin

# List supported source formats and styles.
def "main supports" [] {
    {
        source: ['builtin.bib', 'better.bib'],
        # `*.extended.csl`可被加载，但每个条目会被重复一遍，实际用不了
        style: ['gb-7714-2025-numeric.compliant'],
    } | to json
}

# Format a bibliography of the entries from stdin.
def main [
    style?: string = 'gb-7714-2025-numeric.compliant', # The bibliography style to use
]: string -> string {
    cd ($env.CURRENT_FILE | path dirname | path dirname)

    let source = (
        $in
        # 将键里的`.`改为`-`，因为SILE不支持`.`
        | str replace --all --multiline '^@[a-z]+\{gbt7714[b.\d]+:\d+,$' { str replace --all '.' '-' }
        # 处理SILE不支持的 BibLaTeX 语法：Too many commas in name '…'
        | str replace --all --regex ', (juniorcomma|useprefix)=(true|false)' ''
        # 删除注释，因为SILE似乎会忽略首段注释后的全部条目
        | str replace --all --multiline '^%.+$' ''
    )
    let style = open --raw (['target/style-cache', $"($style).csl"] | path join)

    let locale = (
        # 只处理 zh-CN locale，因为 en-US locale 用不到
        open --raw (['target/style-cache', 'locales-zh-CN.xml'] | path join)
        # 把 ordinal term 设成 U+00A0 NO-BREAK SPACE，因为SILE要求它非空，而且连 U+0020 SPACE 也算空
        | str replace '<term name="ordinal"/>' '<term name="ordinal">&#xA0;</term>'
    )

    mkdir target/sile-cache/
    cd target/sile-cache/

    # 让SILE保留条目顺序
    # SILE支持用`\nocite{…}`或`\printbibliography[cited=false]`列出全部条目，但Lua表不保留插入顺序，需要另外存储顺序
    (
        open --raw ([(readlink --canonicalize (which sile).0.path), '../../share/sile/packages/bibtex/support/bibparser.lua'] | path join)
        | str replace 'local function parseBibtex (fn, biblio)' 'local function parseBibtex (fn, biblio, keyOrder)'
        | str replace 'biblio[ent.label] = consolidateEntry(entry, ent.label)' {|line| "keyOrder[i] = ent.label\n" + $line }
        | save --force patched-bibparser.lua
    )

    $source o> ref.bib
    $style o> style.csl
    $locale o> locales-zh-CN.xml

    '
\begin{document}
\begin{lua}

local CslLocale = require("packages.bibtex.csl.locale")
local CslStyle = require("packages.bibtex.csl.style")
local CslEngine = require("packages.bibtex.csl.engine")
local parseBibtex = require("patched-bibparser").parseBibtex
local bib2csl = require("packages.bibtex.support.bib2csl")

local locale, err1 = CslLocale.read("locales-zh-CN.xml")
local style, err2 = CslStyle.read("style.csl")
local engine = CslEngine(style, locale)

local bib, keyOrder = {}, {}
parseBibtex("ref.bib", bib, keyOrder)

for i, key in ipairs(keyOrder) do
  local entry = bib2csl(bib[key], i)
  print(engine:reference(entry))
end

\end{lua}
\end{document}
    ' o> main.sil

    sile main.sil
    | str replace --all '<bibBoxForIndent>' ''
    | str replace --all '</bibBoxForIndent>' ' '
    | str replace --all --regex '</?bib(URL|DOI)>' ''
    # `&amp;` is the only XML escape used at present.
    | str replace --all '&amp;' '&'
}
