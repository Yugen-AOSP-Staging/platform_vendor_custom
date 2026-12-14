# Geist Sans and Geist Serif

Geist Sans is the default `sans-serif` typeface for YugenProject and Geist
Serif (`GeistSerif-Regular.ttf`) is the `serif` typeface, used for titles.
Both are licensed under the SIL Open Font License 1.1, see `OFL.txt`.

Upstream: https://github.com/vercel/geist-font (v1.x static TTFs)

## How it is wired

Android 17 no longer ships a hand-written `fonts.xml`: the system font
configuration is generated at build time from `font_config.json` files
(`frameworks/base/data/fonts`, `external/roboto-fonts`, ...), and
`SystemFonts` layers an OEM customization on top of it:

* `/product/etc/fonts_customization.xml` - `fonts_customization.xml` here.
* `/product/fonts/` - the `.ttf` files.

A `customizationType="new-named-family"` entry with the same `name` as a
system family replaces that family (`FontListParser.readFamilies` skips
system families whose name is defined by the customization).
`sans-serif` is overridden, so the whole UI, SystemUI, Settings and every
`sans-serif` consumer render in Geist Sans, while `monospace` and the rest
of the fallback chain (Noto, emoji, CJK, ...) are untouched.

`serif` is overridden the same way, so serif text (including Compose's
`FontFamily.Serif`, and the `geist-serif` alias registered alongside it)
renders in Geist Serif. Settings ships its own copy of the static Regular
in `res/font/geist_serif.ttf` so the Compose homepage title does not depend
on the platform family being resolvable at runtime.

This keeps the change inside `vendor/custom`: no fork of
`platform_frameworks_base` or `platform_external_roboto-fonts` is needed.

## Weights

Geist Sans is a static family here, so the weights Android actually asks
for are shipped explicitly:

| File | Weight | Style |
| --- | --- | --- |
| `Geist-Regular.ttf` | 400 | normal |
| `Geist-Italic.ttf` | 400 | italic |
| `Geist-Medium.ttf` | 500 | normal |
| `Geist-MediumItalic.ttf` | 500 | italic |
| `Geist-Bold.ttf` | 700 | normal |
| `Geist-BoldItalic.ttf` | 700 | italic |

Medium matters: Material components use `sans-serif-medium`, and without a
500 weight the closest match would be Bold.

Geist Serif ships as a single static Regular for now; Android synthesises
the heavier weights from it. Upstream also publishes alternate serif
treatments (`GeistSerif-Square`, `-Triangle`, `-Heart`) and a variable
`GeistSerif[ELSH].ttf` if a different terminal shape is ever wanted.

## Reverting

Drop the `# Fonts` block from `config/common.mk`. The customization XML and
the font files are the only things added, so removing them restores Roboto.
