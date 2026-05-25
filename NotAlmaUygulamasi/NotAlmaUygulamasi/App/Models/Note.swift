import Foundation

struct Note: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var content: String
    let createdAt: Date
    var updatedAt: Date
    
    init(id: UUID = UUID(), title: String = "", content: String = "", createdAt: Date = Date(), updatedAt: Date = Date()) {
        self.id = id
        self.title = title
        self.content = content
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
    
    mutating func update(updatedTitle: String, updatedContent: String) {
        self.title = updatedTitle
        self.content = updatedContent
        self.updatedAt = Date()
    }

    var displayTitle: String {
        title.isEmpty ? "Başlıksız Not" : title
    }
}
