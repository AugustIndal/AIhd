import SwiftUI

struct PlanView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Today's Outline") {
                    Row(title: "Stand-up", time: "10:00-10:15", icon: "person.2")
                    Row(title: "Client call", time: "11:00-12:00", icon: "phone")
                    Row(title: "Deep work: Q3 deck", time: "14:00-15:30", icon: "brain.head.profile")
                    Row(title: "1:1", time: "16:30-17:00", icon: "person")
                }
                Section("Top 3 (preview)") {
                    Label("Finish outline", systemImage: "checkmark.circle")
                    Label("Send recap to Sam", systemImage: "checkmark.circle")
                    Label("Book bus ticket", systemImage: "checkmark.circle")
                }
            }
            .navigationTitle("Plan")
        }
    }

    struct Row: View {
        let title: String
        let time: String
        let icon: String

        var body: some View {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .imageScale(.large)
                    .frame(width: 28, height: 28)
                    .foregroundStyle(.accentColor)
                VStack(alignment: .leading) {
                    Text(title)
                    Text(time)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical, 4)
        }
    }
}

#Preview {
    PlanView()
}
