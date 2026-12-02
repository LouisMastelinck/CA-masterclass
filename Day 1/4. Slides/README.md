# Slides

`deck/` is the source of the theory deck: one HTML file per slide in `deck/slides/`, the order and sections in `deck/deck.json`, and the look in `deck/deck.css`. It is a copy of the online slides artifact.

`build/` turns that source into `../Entra-ID-theory.pptx`, a native PowerPoint file with editable shapes, tables and speaker notes.

## Rebuild the PowerPoint

```powershell
& ".\build\build.ps1" -Check
```

1. `page.py` puts all slides on one page with the PowerPoint fonts (Arial Narrow, Arial, Consolas).
2. Headless Edge lays the page out, and `measure.js` records where every box, rule, arrow, table and line of text lands.
3. `build.js` rebuilds each slide in PowerPoint at those positions with pptxgenjs, adds the notes and sections, then `apply_theme.js` writes the theme colours.
4. With `-Check`, `export.ps1` opens the result in PowerPoint and exports every slide as an image, and `sheet.py` tiles them into `build/png/sheet*.png` so you can review them.

Needs Node.js, Python, Microsoft Edge and, for `-Check`, PowerPoint. The contact sheets also need Pillow (`pip install pillow`); without it you still get one image per slide. The first run installs pptxgenjs and node-html-parser into `build/node_modules`.

## Change a slide

Edit the HTML in `deck/slides/`, or edit the online deck and copy its files back here, then rebuild. Slides support the classes in `deck.css`, tables, `x-connector` arrows (inline or with `x1 y1 x2 y2`), absolutely placed boxes and SVG circles. Anything else won't come through to PowerPoint.

Edits made directly in the .pptx are lost on the next rebuild.
