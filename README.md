# media9nf

media9nf embeds video and audio in PDF files using the same commands as
[media9](https://ctan.org/pkg/media9): `\includemedia`, `\addmediapath` and
`\mediabutton`, but without Flash.

media9 plays video and audio through Flash players (`VPlayer.swf`,
`APlayer.swf`). Adobe ended Flash in December 2020, and current versions of
Acrobat Reader no longer play that content. media9nf embeds the media file
itself as a RichMedia annotation, and the PDF viewer plays it with its own
player.

## Usage

```latex
\usepackage{media9nf}
...
\includemedia[
  width=0.85\textwidth,
  activate=onclick,
  deactivate=pageinvisible
]{\includegraphics{poster.jpg}}{sample.mp4}
```

Existing media9 documents should work after changing `\usepackage{media9}` to
`\usepackage{media9nf}`. If a document still calls a Flash player, for example
`\includemedia[addresource=video.mp4, flashvars={source=video.mp4}]{...}{VPlayer.swf}`,
media9nf skips the `.swf` file, embeds `video.mp4` directly and prints a
warning. `mediacommand` actions written for Flash ActionScript are not
supported. A `\mediabutton` that uses one activates the annotation instead.

Files ending in `.mp3`, `.wav`, `.ogg` and `.aac` are embedded as sound. Any
other file is embedded as video. H.264 MP4 is the safest choice for video.

### Package options

`draft`, `final`, `attachfiles`, `bigfiles`, `activate`, `deactivate`,
`windowed`, `transparent`, `passcontext`, `playbutton`, `noplaybutton`,
`width`, `height`, `totalheight`, `keepaspectratio`, `scale`, plus the driver
options `pdftex`, `luatex`, `xetex`, `dvips` and `dvipdfmx`.

### `\includemedia` options

The same as the package options, plus `label`, `addresource` and `flashvars`.

### `\mediabutton` options

`draft`, `final`, `mediacommand`, `jsaction`, `overbg`, `overfg`, `tooltip`.

See the [media9 manual](https://ctan.org/pkg/media9) for what each option does.

## Requirements

A LaTeX format from 2022-06-01 or later, and the `pdfbase` package, which
comes with media9.

## Viewer support

Playback depends on the viewer. RichMedia annotations are supported by Adobe
Acrobat and Acrobat Reader, and by KDE Okular. Most browser PDF viewers, macOS
Preview and SumatraPDF show the poster image but do not play the media. Test
your PDF in the viewer your audience will use.

## Examples

- `video_playback.tex`: an article with an embedded MP4.
- `beamer_video.tex`: a beamer slide with an embedded MP4.

Both use `sample.mp4` and `poster.jpg` from this repository. Compile them with
`pdflatex`.

## License

Copyright (C) 2026 Gonçalo Pena

This work may be distributed and/or modified under the conditions of the LaTeX
Project Public License, either version 1.3c of this license or (at your
option) any later version. The latest version of this license is at
<https://www.latex-project.org/lppl.txt>.

This work has the LPPL maintenance status `maintained`. The Current Maintainer
of this work is Gonçalo Pena.
