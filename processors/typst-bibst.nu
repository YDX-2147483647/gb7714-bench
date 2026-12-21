#!/usr/bin/env -S nu --stdin

# List supported source formats and styles.
def "main supports" [] {
    {
        source: ['builtin.bib', 'better.bib'],
    } | to json
}

# Format a bibliography of the entries from stdin.
def main []: string -> string {
    let source = $in
    $source | uv run --directory typst_etc/ common.py -- '
#import "@local/bibst:0.0.0": init-bibliography, render-bibliography
#show: init-bibliography.with(
  sys
    .inputs
    .source
    // 临时处理 unsupported TeX command in BibTeX value
    .replace("\\mkbibemph", "")
    .replace("\\textit", "")
    .replace("\\,", " ")
    .replace("\\textless", "<")
    .replace("\\textgreater", ">")
    .replace("\\textbar", "-"),
)

#show h.where(amount: 0.5em): " " // 让 [1] 后的空白能输出到 HTML
#render-bibliography(title: none, full: true)
' '{}' '//body//p'
}
