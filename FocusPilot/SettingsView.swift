import SwiftUI

struct SettingsView: View {
    @State private var snapshotTime = Calendar.current.date(bySettingHour: 7, minute: 30, second: 0, of: Date()) ?? Date()
    @State private var includeEmail = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Daily Snapshot") {
                    DatePicker("Send at", selection: $snapshotTime, displayedComponents: .hourAndMinute)
                    Toggle("Email me the snapshot (later)", isOn: $includeEmail)
                        .tint(.gray)
                }

                Section("Appearance") {
                    Picker("Theme", selection: .constant(0)) {
                        Text("System").tag(0)
                        Text("Light").tag(1)
                        Text("Dark").tag(2)
                    }
                }

                Section("About") {
                    Label("FocusPilot (MVP shell)", systemImage: "info.circle")
                    Text("No data leaves your device in this proof of concept.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
