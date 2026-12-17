import Foundation
import SwiftData

enum JoinError: LocalizedError {
    case invalidCode

    var errorDescription: String? {
        switch self {
        case .invalidCode:
            return "That join code looks invalid. Please check and try again."
        }
    }
}

final class GroupService {
    static let shared = GroupService()
    private init() {}

    // Simulate joining a group by code and returning a SwiftData @Model `Group` instance
    func joinGroup(code: String) async throws -> Group {
        try await Task.sleep(nanoseconds: 800_000_000) // Simulate network delay

        let trimmed = code.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 4 else {
            throw JoinError.invalidCode
        }

        // Create a deterministic name from the code for demo purposes
        let groupName = "Group_" + trimmed.uppercased()
        return Group(name: groupName, code: trimmed.uppercased())
    }
}
