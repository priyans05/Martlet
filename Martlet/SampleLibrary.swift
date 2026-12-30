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

struct Reading: Identifiable {
    let id: String
    let section: LibrarySection
    let title: String
    let summary: String
    let explanation: String
    let example: String
    let question: String
    let answer: String

    static let samples = [
        Reading(
            id: "SE-0395", section: .proposals, title: "Observation",
            summary: "Track changes to the properties a view reads.",
            explanation: "Imagine a reading list where each book has a title and a page number. A view showing just the title can stay the same as you turn the pages.",
            example: """
            @Observable
            final class Book {
                var title = "Swift"
                var page = 1
            }
            """,
            question: "What happens when I turn a page?",
            answer: "A view that reads book.page can update. A view that only reads book.title has no dependency on the page number."
        ),
        Reading(
            id: "SE-0413", section: .proposals, title: "Typed throws",
            summary: "Specify which error a function can throw.",
            explanation: "A reader can fail to open a book when its file is missing. Putting the error type in the signature tells callers exactly which failures to handle.",
            example: """
            enum BookError: Error { case missingFile }

            func open(_ file: URL?) throws(BookError) -> URL {
                guard let file else { throw .missingFile }
                return file
            }
            """,
            question: "Can open throw a different type?",
            answer: "No. Every error leaving open must be a BookError."
        ),
        Reading(
            id: "SE-0306", section: .proposals, title: "Actors",
            summary: "Protect shared mutable state from concurrent access.",
            explanation: "Two tasks might finish reading at the same time. An actor can keep their updates to a shared counter from interfering with each other.",
            example: """
            actor ReadingLog {
                private var count = 0

                func finishBook() { count += 1 }
            }
            """,
            question: "Why use an actor here?",
            answer: "The actor serializes access to count. Each increment finishes before the next one starts."
        ),
        Reading(
            id: "Language Guide", section: .book, title: "The Basics",
            summary: "Choose between constants and variables.",
            explanation: "A book keeps its title while the current page changes. Declare the title with let and the page with var.",
            example: """
            let title = "Swift"
            var page = 1
            page += 1
            """,
            question: "Can I change title later?",
            answer: "A constant can only be assigned once. Use var if the title needs to change."
        )
    ]
}
