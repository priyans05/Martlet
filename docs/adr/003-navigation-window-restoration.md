# ADR-003: Navigation and window restoration

**Accepted · 30 December 2026**

Outside an active search, the sidebar and list follow the reader. Each window has independent Back and Forward history. Opening a document from a list, link or search adds a step. Back returns to the previous passage.

Links open in the current window. Command-click or choose “Open in New Window” for a separate window.

## Search

- **Preview** — Single-click or use ↑/↓ to preview matches. Keep results visible in the middle column. Previews skip history.
- **Read** — Double-click or press Return to open the matching passage and collapse results. Highlight the term and let readers jump between matches.
- **Resume** — Links and Back/Forward preserve the active search. Click the search field to restore results with the same query, filters, selection and scroll position.
- **Clear** — Keep the current passage and restore its usual sidebar and list.

## Relaunch

Restore every window open at quit, including its document, reading position and history. Restore active searches collapsed, preserving the query, filters, selection and scroll position.

Navigation architecture, restoration mechanics and handling removed documents in history or restored windows remain open.
