# ADR-002: Storage and search

**Accepted · 30 December 2026**

Use GRDB with two SQLite databases, each with its own FTS5 index. Replacing the library leaves personal data intact.

- **Library** — Bundle Swift Evolution proposals and the Swift book for offline use. Check quietly for updates. With reader approval, download and validate a full replacement before switching. Mark new and changed items. Keep the current library on failure. V1 retains only the latest version.
- **Personal** — Store notes, highlights, saved items, chats, recent searches and window state locally. Readers can delete searches individually or clear all.

Use stable document IDs across updates. Save each highlight’s original text, context and location. If a source disappears, retain its title and ID, mark it unavailable and keep annotations searchable and editable. After updates or a source’s return, reconnect only verified matches. Preserve and flag changed or uncertain passages for review.

Rank proposals, chapters, saved items, notes, individual highlights and saved chats together by relevance. Label and filter by source. Keep live Apple documentation search separate.

Open questions include cross-index scoring and how to handle saved items that reference removed documents.
