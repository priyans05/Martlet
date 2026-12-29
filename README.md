# Martlet

**Learn Swift on Mac.**

> **Early work in progress.** Initial macOS 15 SwiftUI project scaffold is in place; architecture decisions (ADRs) and v1 features are up next.

Learning Swift usually means juggling Swift Evolution tabs, saved articles, and copy-pasting context into AI chats by hand. Martlet is a native macOS app that keeps your Swift reading library, notes, and your own AI agent in one place.

**Offline-first and private by default.** Notes, highlights, saved articles, and chats stay on your Mac; nothing leaves your device unless you ask an online agent.

## v1 Roadmap (macOS)

- [ ] **Offline Swift library** — Swift Evolution proposals and the latest *Swift Programming Language* book, searchable offline with user-chosen updates and change markers.
- [ ] **Notes, highlights & listening** — Notes across your library, highlights that survive updates, and offline listening with macOS speech (skipping code).
- [ ] **Articles, videos & Apple docs** — Private offline copies of articles you save, YouTube in its official player, and quick access to Apple's official documentation or Xcode.
- [ ] **Bring your own AI agent** — Ask about the current page or your library using your installed agent or local model, with cited passages, read-only source switches, and MCP for external agents.

## Requirements & Building

- macOS 15+ and Xcode with Swift 6.
- Open `Martlet.xcodeproj` in Xcode, or run:

```sh
xcodebuild -project Martlet.xcodeproj -scheme Martlet -destination 'platform=macOS' test
```

## License

Apache License 2.0 — see [LICENSE](LICENSE). Please hold off on large pull requests until the first architecture decisions (ADRs) land.

*Swift and Xcode are trademarks of Apple Inc. Martlet is an independent open-source project and is not affiliated with or endorsed by Apple.*
