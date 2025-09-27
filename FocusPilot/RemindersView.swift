import SwiftUI

struct RemindersView: View {
    @State private var t15 = true
    @State private var t10 = true
    @State private var t05 = true
    @State private var timeSensitive = true
    @State private var critical = false // placeholder until feature is wired up

    var body: some View {
        NavigationStack {
            Form {
                Section("Meeting Guardian (stages)") {
                    Toggle("T-15 soft reminder", isOn: $t15)
                    Toggle("T-10 ready check", isOn: $t10)
                    Toggle("T-5 last call", isOn: $t05)
                }

                Section("Alert intensity (preview)") {
                    Toggle("Time-Sensitive alerts", isOn: $timeSensitive)
                    Toggle("Critical alerts (later)", isOn: $critical)
                        .tint(.gray)
                }

                Section("Copy preview") {
                    Text("\"Time to join now: 10:00 stand-up.\"")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Remind")
        }
    }
}

#Preview {
    RemindersView()
}
