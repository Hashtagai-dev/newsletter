# Email editor

```
EmailEditor                  blocks state (signals), selection, undo
├── BlockPalette             heading, text, image, button, divider, spacer, columns (2/3), social, footer, raw HTML
├── EmailCanvas              renders blocks with the template's styles at 600 px; drag to reorder; click to select
│   └── BlockView            per type; inline text editing (bold, italic, link, merge tag)
├── BlockSettings            side panel: padding, alignment, colours, image (upload, alt, link), button (text, url, colour)
└── EditorModeSwitch         Blocks · Markdown · HTML (converting into HTML is one-way, with a warning)
```

**Rules:**
- Blocks are JSON; `packages/email-render` turns them into MJML → HTML. The editor never
  writes HTML directly.
- **Merge tags** are inserted from a `TagPicker` (the known attributes + a fallback field),
  shown as chips in the text.
- **Images:**
  - uploaded and resized to 1200 px max width;
  - served from the app's CDN;
  - alt text required (preflight).
- **Dark mode preview:** apply `prefers-color-scheme: dark` styles; warn about logos with
  transparent backgrounds.
- **Accessibility of the output:** semantic headings, `lang` set, a 14 px minimum text, a
  4.5:1 contrast check in the preflight.
