import Foundation
import SwiftData

@Model
final class Group: Identifiable, Hashable {
    @Attribute(.unique) var id: UUID
    var name: String
    var code: String
    var createdAt: Date

    init(id: UUID = UUID(), name: String, code: String, createdAt: Date = Date()) {
        self.id = id
        self.name = name
        self.code = code
        self.createdAt = createdAt
    }

    // MARK: - Hashable
    static func == (lhs: Group, rhs: Group) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
