import Foundation

enum LibrarySection: Hashable, CaseIterable {
    case proposals
    case book
    case articles
    case videos
    case documentation
    case notes
    case highlights
    case chats

    var title: LocalizedStringResource {
        switch self {
        case .proposals: .sidebarProposals
        case .book: .sidebarBook
        case .articles: .sidebarArticles
        case .videos: .sidebarVideos
        case .documentation: .sidebarDocumentation
        case .notes: .sidebarNotes
        case .highlights: .sidebarHighlights
        case .chats: .sidebarChats
        }
    }

    var symbol: String {
        switch self {
        case .proposals: "doc.text"
        case .book: "book"
        case .articles: "newspaper"
        case .videos: "play.rectangle"
        case .documentation: "globe"
        case .notes: "note.text"
        case .highlights: "highlighter"
        case .chats: "bubble.left.and.bubble.right"
        }
    }
}
