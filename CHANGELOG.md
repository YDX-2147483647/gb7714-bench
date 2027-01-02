# Changelog

All notable changes to this project will be documented in this file, with the following exceptions.

- The versions of LaTeX processors are not pinned due to technical limitations. Please refer to `tex-versions.yaml` in GitHub [Releases](https://github.com/YDX-2147483647/gb7714-bench/releases)/[Actions](https://github.com/YDX-2147483647/gb7714-bench/actions/workflows/ci.yaml) for their actual versions.

- Changes to the [website](./website/) are not documented here either. At present, its changes are mainly trivial UI improvements. You can inspect the [git commit history](https://github.com/YDX-2147483647/gb7714-bench/commits/main/website/) if you are really interested.

All dates in this file are in UTC+8.

Changes to the processors that do not affect the results are marked with 👻.

<!-- TODO: This line will reduce merge conflicts. Please remove before merging. -->

### Changed

Styles:

- Update gb-7714-2025-numeric.extended from 2026-01-02 to 2026-08-09. ([#47](https://github.com/YDX-2147483647/gb7714-bench/pull/47))

  - [期刊起讫年份由一字线改为短横线](https://github.com/zotero-chinese/styles/commit/eca3a03b73a97ac20160029c9f4842d33298791e)
  - [改进文献类型标识](https://github.com/zotero-chinese/styles/commit/a57a7057a88d57f35dee15a743fedc3cdd5c237d) ([zotero-chinese/styles#709](https://github.com/zotero-chinese/styles/pull/709))


## [Unreleased]

### Added

Processors:

- Add typst-bibst. ([#78](https://github.com/YDX-2147483647/gb7714-bench/pull/78))

  [Bibst](https://github.com/MoFChen/bibst) is the processor used by a [Typst template for Northeast Normal University (NENU)](https://github.com/MoFChen/nenust).

### Changed

Processors:

- citum: 👻 Update from v0.84.1 to [v0.85.0](https://github.com/citum/citum-core/releases/tag/v0.85.0). ([#75](https://github.com/YDX-2147483647/gb7714-bench/pull/75))

- pandoc: 👻 Update from v3.14 to [v3.15](https://github.com/jgm/pandoc/releases/tag/3.15). ([#75](https://github.com/YDX-2147483647/gb7714-bench/pull/75))

- typst_etc: 👻 Update lxml from 6.1.3 to 6.2.1. ([#81](https://github.com/YDX-2147483647/gb7714-bench/pull/81))

  The lxml package is used to parse the HTML compiled by Typst.

### Fixed

- tex_etc: 👻 Correct the version pattern for LaTeX2e. ([#75](https://github.com/YDX-2147483647/gb7714-bench/pull/75))

  The previous pattern did not cover `LaTeX2e <2026-11-01> patch level 1`.

## [2026-12-19](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-12-19)

### Changed

Data:

- 👻 Update [from 2026-12-11 `a0f52e8` to 2026-12-19 `2cc19c5`](https://github.com/typst-doc-cn/bib-csl-dev-data/pull/11). ([#74](https://github.com/YDX-2147483647/gb7714-bench/pull/74))

## [2026-12-18](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-12-18)

### Added

Processors:

- Add sile. ([#72](https://github.com/YDX-2147483647/gb7714-bench/pull/72))

  SILE is a typesetting system created in 2012. It comes with a few standard packages written in Lua, and one of them can produce citations and references from Bib(La)TeX `.bib` files and CSL styles.

### Fixed

Styles:

- 👻 Fetch CSL locales as plaintext files. ([#71](https://github.com/YDX-2147483647/gb7714-bench/pull/71))

  CSL locales are XML. Previously, the files were slightly different from the upstream, because they were (accidentally) fetched as structured data and re-serialized. For example, in previous versions, `<locale xmlns="http://purl.org/net/xbiblio/csl" version="1.0" xml:lang="zh-CN">` in the upstream files was transformed into `<locale version="1.0" lang="zh-CN">`.
  
## [2026-12-11](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-12-11)

### Changed

Data:

- Update [from 2026-10-12 `2001618` to 2026-12-11 `a0f52e8`](https://github.com/typst-doc-cn/bib-csl-dev-data/pull/10). ([#70](https://github.com/YDX-2147483647/gb7714-bench/pull/70))

## [2026-12-10](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-12-10)

### Changed

Processors:

- citum: 👻 Update from v0.84.0 to [v0.84.1](https://github.com/citum/citum-core/releases/tag/v0.84.1). ([#69](https://github.com/YDX-2147483647/gb7714-bench/pull/69))

- zotero: 👻 Update citeproc-js from v2.4.63 to [v2.5.0](https://github.com/zotero/citeproc-js/blob/2.5.0/CHANGES.txt#L1-L19). ([#69](https://github.com/YDX-2147483647/gb7714-bench/pull/69))

## [2026-11-22](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-11-22)

### Changed

Processors:

- typst_etc: 👻 Update typst-py [from v0.15.0 to v0.15.2](https://github.com/messense/typst-py/compare/v0.15.0...v0.15.2). ([#66](https://github.com/YDX-2147483647/gb7714-bench/pull/66))

  This updates the underlying Typst compiler from v0.15.0 to [v0.15.1](https://typst.app/docs/changelog/0.15.1/).

- typst-omni-gb7714: Update from v0.0.1114 to [v0.0.1121](https://github.com/typst-omni-gb7714/omni-gb7714/commit/a352f807c6b1e1bcda07e75e7602cb853156487d). ([#67](https://github.com/YDX-2147483647/gb7714-bench/pull/67))

  v0.0.1121 fixed the regression bug introduced in v0.0.1113 that changed some `[J/OL]` to `[J]`. ([omni-gb7714#27](https://github.com/typst-omni-gb7714/omni-gb7714/issues/27 "0.0.1113 导致很多 [J/OL] 变成 [J]，是否是预期行为？ · Issue #27 · typst-omni-gb7714/omni-gb7714"))

## [2026-11-19](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-11-19)

### Changed

Processors:

- citum: 👻 Update from v0.83.0 to [v0.84.0](https://github.com/citum/citum-core/releases/tag/v0.84.0). ([#65](https://github.com/YDX-2147483647/gb7714-bench/pull/65))

- pandoc: 👻 Update from v3.13 to [v3.14](https://github.com/jgm/pandoc/releases/tag/3.14). ([#65](https://github.com/YDX-2147483647/gb7714-bench/pull/65))

- typst-omni-gb7714: Update [from v0.0.921 to v0.0.1114](https://github.com/typst-omni-gb7714/omni-gb7714/compare/e7301afd10bcf1fa7b6bc38938594c22f2091280...b24ecb3e2e9b01572ccf814eb387961407f53fe4). ([#65](https://github.com/YDX-2147483647/gb7714-bench/pull/65))

  v0.0.1113 introduced a regression bug that changed some `[J/OL]` to `[J]`. ([omni-gb7714#27](https://github.com/typst-omni-gb7714/omni-gb7714/issues/27 "0.0.1113 导致很多 [J/OL] 变成 [J]，是否是预期行为？ · Issue #27 · typst-omni-gb7714/omni-gb7714"))

## [2026-10-29](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-10-29)

### Changed

Processors:

- citum: Update from v0.82.0 to [v0.83.0](https://github.com/citum/citum-core/releases/tag/v0.83.0). ([#61](https://github.com/YDX-2147483647/gb7714-bench/pull/61))

- pandoc: 👻 Update from v3.12 to [v3.12.1](https://github.com/jgm/pandoc/releases/tag/3.12.1), and then to [v3.13](https://github.com/jgm/pandoc/releases/tag/3.13). ([#61](https://github.com/YDX-2147483647/gb7714-bench/pull/61))

- tex_etc: 👻 Pin the version of pdftotext to 25.12. ([#61](https://github.com/YDX-2147483647/gb7714-bench/pull/61))

  This is a CLI tool provided by [poppler](https://poppler.freedesktop.org/). Previously, pdftotext versions from 24.02 to 25.12 were used, and its outputs were always the same. However, the outputs changed in [`poppler-25.12.0-42-g46236104`](https://gitlab.freedesktop.org/poppler/poppler/-/commit/46236104112bd853ca6c7158a376097725909324 "TextOutputDev: Fix erroneous newline for flipped pages") in [poppler!1971](https://gitlab.freedesktop.org/poppler/poppler/-/merge_requests/1971 "TextOutputDev: Unifiy TextOutputDev::dump() and getText() (!1971)"), so now it is necessary to pin its version.

## [2026-10-17](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-10-17)

### Changed

Data:

- Update [from 2026-09-11 `037d844` to 2026-10-12 `2001618`](https://github.com/typst-doc-cn/bib-csl-dev-data/pull/8). ([#60](https://github.com/YDX-2147483647/gb7714-bench/pull/60))

## [2026-10-06](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-10-06)

### Changed

Processors:

- typst-omni-gb7714: 👻 Update [from v0.0.813 to v0.0.921](https://github.com/typst-omni-gb7714/omni-gb7714/compare/ccae6cc2e331827e1ef7bcee70987f99a1783567...e7301afd10bcf1fa7b6bc38938594c22f2091280). ([#51](https://github.com/YDX-2147483647/gb7714-bench/pull/51))

- citum: 👻 Update from v0.80.0 to [v0.81.0](https://github.com/citum/citum-core/releases/tag/v0.81.0), and then to [v0.82.0](https://github.com/citum/citum-core/releases/tag/v0.82.0). ([#51](https://github.com/YDX-2147483647/gb7714-bench/pull/51), [#58](https://github.com/YDX-2147483647/gb7714-bench/pull/58))

- biblatex-gb7714-2025: 👻 Update the version pattern for biblatex. ([#51](https://github.com/YDX-2147483647/gb7714-bench/pull/51))

  Previously, the pattern matches v3.22, but not v3.22a.

- typst_etc: 👻 Update lxml from 6.1.1 to 6.1.3. ([#57](https://github.com/YDX-2147483647/gb7714-bench/pull/57))

  The lxml package is used to parse the HTML compiled by Typst.

- pandoc: 👻 Update from v3.11 to [v3.12](https://github.com/jgm/pandoc/releases/tag/3.12). ([#58](https://github.com/YDX-2147483647/gb7714-bench/pull/58))

## [2026-09-21](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-09-21)

### Changed

Processors:

- zotero: 👻 Update `@citation-js/*` packages from v0.8.2 to [v0.9.0](https://github.com/citation-js/citation-js/blob/main/CHANGELOG.md#-2026-09-18). ([#50](https://github.com/YDX-2147483647/gb7714-bench/pull/50))

## [2026-09-11](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-09-11)

### Changed

Data:

- Update [from 2026-08-30 `4b9df6a` to 2026-09-11 `037d844`](https://github.com/typst-doc-cn/bib-csl-dev-data/pull/7). ([#46](https://github.com/YDX-2147483647/gb7714-bench/pull/46))

## [2026-08-31](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-08-31)

### Changed

Processors:

- pandoc: 👻 Update from v3.10.2 to [v3.11](https://github.com/jgm/pandoc/releases/tag/3.11). ([#45](https://github.com/YDX-2147483647/gb7714-bench/pull/45))

## [2026-08-30](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-08-30)

### Changed

Data:

- Update [from 2026-08-09 `a30df3d` to 2026-08-30 `4b9df6a`](https://github.com/typst-doc-cn/bib-csl-dev-data/pull/6). ([#44](https://github.com/YDX-2147483647/gb7714-bench/pull/44))

## [2026-08-15](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-08-15)

### Changed

Processors:

- typst-omni-gb7714: Update [from v0.0.807 to v0.0.813](https://github.com/typst-omni-gb7714/omni-gb7714/compare/b99abb8f81aeb6b2bfe06fa52d6767b0d02028ee...ccae6cc2e331827e1ef7bcee70987f99a1783567). ([#43](https://github.com/YDX-2147483647/gb7714-bench/pull/43))

- citum: 👻 Update from v0.79.0 to [v0.80.0](https://github.com/citum/citum-core/releases/tag/v0.80.0). ([#43](https://github.com/YDX-2147483647/gb7714-bench/pull/43))

- pandoc: 👻 Update from v3.10.1 to [v3.10.2](https://github.com/jgm/pandoc/releases/tag/3.10.2). ([#43](https://github.com/YDX-2147483647/gb7714-bench/pull/43))

## [2026-08-09](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-08-09)

### Changed

Data:

- Update [from 2026-08-01 `d6967ad` to 2026-08-09 `a30df3d`](https://github.com/typst-doc-cn/bib-csl-dev-data/pull/5). ([#40](https://github.com/YDX-2147483647/gb7714-bench/pull/40))

## [2026-08-07](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-08-07)

### Changed

Processors:

- typst-omni-gb7714: Update [from v0.0.718 to v0.0.807](https://github.com/typst-omni-gb7714/omni-gb7714/compare/0a00735fd450aaee640ee5e68a3e19e6e3c0cfd2...b99abb8f81aeb6b2bfe06fa52d6767b0d02028ee). ([#36](https://github.com/YDX-2147483647/gb7714-bench/pull/36))

  `*.{builtin,better}.json` have been supported since omni-gb7714 [v0.0.801](https://github.com/typst-omni-gb7714/omni-gb7714/commit/93983231e01b88dd101e30f331e341b66a90350a).

- citum: Update from v0.78.0 to [v0.79.0](https://github.com/citum/citum-core/releases/tag/v0.79.0). ([#36](https://github.com/YDX-2147483647/gb7714-bench/pull/36))

- pandoc: 👻 Update from v3.10 to [v3.10.1](https://github.com/jgm/pandoc/releases/tag/3.10.1). ([#36](https://github.com/YDX-2147483647/gb7714-bench/pull/36))

## [2026-08-01](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-08-01)

### Changed

Data:

- Update [from 2026-07-10 `42e5c08` to 2026-08-01 `d6967ad`](https://github.com/typst-doc-cn/bib-csl-dev-data/pull/2). ([#37](https://github.com/YDX-2147483647/gb7714-bench/pull/37))

## [2026-07-30](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-07-30)

### Added

Processors:

- Add citum. ([#25](https://github.com/YDX-2147483647/gb7714-bench/pull/25))

  Citum is a new processor created in 2026. Its support for GB/T 7714 improved significantly in [citum v0.77](https://github.com/citum/citum-core/releases/tag/v0.77.0) and [v0.78](https://github.com/citum/citum-core/releases/tag/v0.78.0).

## [2026-07-24](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-07-24)

### Changed

Processors:

- typst-omni-gb7714: Update [from 2026-04-27 `a1e3e2f` to v0.0.717 (2026-07-16 `c3b056d`)](https://github.com/typst-omni-gb7714/omni-gb7714/compare/a1e3e2f82915e438f7e567dc3b781e01cecd60ec...c3b056d9e86ac24c70657ef3a372b22c643db986), and then to [v0.0.718](https://github.com/typst-omni-gb7714/omni-gb7714/pull/7). ([#26](https://github.com/YDX-2147483647/gb7714-bench/pull/26), [#28](https://github.com/YDX-2147483647/gb7714-bench/pull/28))

- zotero: 👻 Update `@citation-js/*` packages from v0.8.1 to [v0.8.2](https://github.com/citation-js/citation-js/blob/main/CHANGELOG.md#-2026-07-13). ([#28](https://github.com/YDX-2147483647/gb7714-bench/pull/28))

## [2026-07-11](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-07-11)

### Changed

Data:

- Update [from 2026-06-24 `5a47433` to 2026-07-10 `42e5c08`](https://github.com/typst-doc-cn/bib-csl-dev-data/compare/5a4743312afd26c337ca4a70b53195d681d111f8...42e5c083a0fbc07aa96c15a5a5746b2804c88a9c). ([#22](https://github.com/YDX-2147483647/gb7714-bench/pull/22))

## [2026-07-10](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-07-10)

### Changed

Processors:

- zotero: 👻 Update `@citation-js/*` packages from v0.7 to [v0.8.1](https://github.com/citation-js/citation-js/blob/main/CHANGELOG.md#081-2026-07-05). ([#15](https://github.com/YDX-2147483647/gb7714-bench/pull/15))

  `@citation-js/plugin-csl` now defaults to CSL 1.0.2. Therefore, the patch added in the release 2026-07-03 is no longer necessary.

- typst-citrus, typst-gb7714-bilingual: 👻 Bump citegeist used in patches from v0.2.2 to [v0.3.0](https://typst.app/universe/package/citegeist/0.3.0). ([#21](https://github.com/YDX-2147483647/gb7714-bench/pull/21))

  These two processors use citegeist to load `*.bib` and do not maintain the order of uncited entries as typst-omni-gb7714 does. As a result, they were patched with a regex hack. Citegeist v0.3.0 (submitted in [typst/packages#5302](https://github.com/typst/packages/pull/5302)) now keeps the order of entries in the original `*.bib` ([alexanderkoller/typst-citegeist#7](https://github.com/alexanderkoller/typst-citegeist/issues/7)), so the patches added for them can be simplified.

### Fixed

Processors:

- tex_etc: Improve the process of extracting text from PDF. ([#14](https://github.com/YDX-2147483647/gb7714-bench/pull/14))

  - Set `pdftotext -raw` to avoid mixing the lines of different entries.
  - Increase the page width from `200em` to `400em` to keep entries with long URLs (e.g., [gbt7714.b.4:10](https://gb7714.zhtyp.top/entry/gbt7714.b.4-10/)) in a single line.

- tex_etc: Handle LaTeX errors correctly. ([#17](https://github.com/YDX-2147483647/gb7714-bench/pull/17))

  Previously, LaTeX errors were ignored, and the cache from previous runs would be taken as the result. This affected `GB-T_7714—2025.better.bib/gbt7714-bibtex-style/default.txt`. They were actually exact copies of `GB-T_7714—2025.builtin.bib/gbt7714-bibtex-style/default.txt`.

  👻 Other results were not affected.

- gbt7714-bibtex-style: Strip unsupported BibLaTeX syntaxes in `*.better.bib`. ([#17](https://github.com/YDX-2147483647/gb7714-bench/pull/17))

  `data/GB-T_7714—2025.better.bib` is for BibLaTeX and contains syntaxes unsupported by BibTeX. They are now stripped before passing to BibTeX.

## [2026-07-03](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-07-03)

### Added

Processors:

- Add pandoc. (e82a38d)

### Changed

Processors:

- zotero: Eliminate the inconsistencies with the Zotero Chinese Community. ([#11](https://github.com/YDX-2147483647/gb7714-bench/pull/11))

  - Remove the logic in `@citation-js/plugin-csl` that downgrades CSL-JSON items from 1.0.2 to 1.0.1. ([citation-js#276](https://github.com/citation-js/citation-js/issues/276))
  - Replace the builtin en-US locale with the latest upstream version to leverage [citation-style-language/locales#357](https://github.com/citation-style-language/locales/pull/357).

- typst_etc: Update the Typst compiler [from v0.14 to v0.15](https://typst.app/docs/changelog/0.15.0/). (02d4c11, 819d2c9)

  This affects the results of typst and typst-modern-nju-thesis, but 👻 not other Typst processors.

- typst-citrus: Update [from a git revision to the recently published v0.2.1](https://github.com/pku-typst/citeproc-typst/compare/1a74b82de6680dcb3b3629b6db2467c4c9b22808...81e1d91a94417c2e1f80dc19537be275f779563d). (8d8524d)

  This resolves [Quotation marks become 》 · Issue #5 · pku-typst/citeproc-typst](https://github.com/pku-typst/citeproc-typst/issues/5).

### Removed

Processors:

- zotero: 👻 Remove `devEngines` from `package.json`. (2a8c38a)

  This makes it possible to use any package manager, not just pnpm. The package manager does not affect the result.

  This also makes maintenance simpler, as dealing with pnpm security issues is no longer within the scope of this project.

### Fixed

Other:

- Keep the order of entries in `tex-versions.yaml`. (c800c91)

  Starting from this release, it will be gbt7714-bibtex-style, biblatex-gb7714-2025, citeproc-lua.

## [2026-06-26](https://github.com/YDX-2147483647/gb7714-bench/releases/tag/2026-06-26)

### Added

Data:

- Check in the data as of [2026-06-24 `5a47433`](https://github.com/typst-doc-cn/bib-csl-dev-data/tree/5a4743312afd26c337ca4a70b53195d681d111f8).

Processors:

- Add initial implementations:

  - zotero
  - LaTeX processors: gbt7714-bibtex-style, biblatex-gb7714-2025, citeproc-lua
  - Typst processors: typst, typst-modern-nju-thesis, typst-gb7714-bilingual, typst-citrus, typst-omni-gb7714

  Most processors support both GB/T 7714—2025 and GB/T 7714—2015, but typst-modern-nju-thesis and typst-omni-gb7714 only support GB/T 7714—2015.

- Add the naive-copy processor for `original.toml` as a reference implementation.

Styles:

- Use the latest CSL styles and locales at present.
