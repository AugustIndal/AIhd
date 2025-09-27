import SwiftUI

struct PlacesView: View {
    @State private var showExitChecklist = true
    @State private var selectedPlace = "Bus Station"
    @State private var checks = Dictionary(uniqueKeysWithValues: SampleData.exitChecklist.map { ($0, false) })

    var body: some View {
        NavigationStack {
            Form {
                Section("Exit Checklist (demo)") {
                    Picker("Place", selection: $selectedPlace) {
                        Text("Bus Station").tag("Bus Station")
                        Text("Office").tag("Office")
                        Text("Hotel").tag("Hotel")
                    }
                    Toggle("Show checklist when leaving", isOn: $showExitChecklist)

                    if showExitChecklist {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(SampleData.exitChecklist, id: \.self) { item in
                                Toggle(item, isOn: Binding(
                                    get: { checks[item] ?? false },
                                    set: { checks[item] = $0 }
                                ))
                            }
                            Text("- This is just a mock. We'll wire it to location later.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                                .padding(.top, 4)
                        }
                    }
                }
            }
            .navigationTitle("Places")
        }
    }
}

#Preview {
    PlacesView()
}
