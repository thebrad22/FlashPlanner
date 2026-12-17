import SwiftUI
import SwiftData

struct GroupDetailView: View {
    let groupId: UUID

    @Environment(\.modelContext) private var modelContext
    @Query private var groups: [StudyGroup]

    private var group: StudyGroup? {
        groups.first(where: { $0.id == groupId })
    }

    var body: some View {
        Group {
            if let group {
                VStack(alignment: .leading, spacing: 16) {
                    Text(group.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Code: \(group.code)")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                .padding()
                .navigationTitle(group.name)
            } else {
                ContentUnavailableView("Group not found", systemImage: "person.3")
            }
        }
    }
}

#Preview {
    do {
        let schema = Schema([StudyGroup.self])
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: schema, configurations: config)
        let context = container.mainContext
        let sample = StudyGroup(name: "Sample Group", code: "ABC123")
        context.insert(sample)
        return NavigationStack { GroupDetailView(groupId: sample.id) }
            .modelContainer(container)
    } catch {
        return Text("Preview failed")
    }
}
