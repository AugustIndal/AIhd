import SwiftUI

struct NowNextView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Now") {
                    Row(item: SampleData.now, highlight: true)
                }
                Section("Next") {
                    Row(item: SampleData.next)
                }
                Section("Later") {
                    ForEach(SampleData.later) { item in
                        Row(item: item)
                    }
                }
            }
            .navigationTitle("Now & Next")
        }
    }

    struct Row: View {
        let item: ScheduleItem
        var highlight: Bool = false

        var body: some View {
            HStack(spacing: 12) {
                Image(systemName: item.icon)
                    .imageScale(.large)
                    .frame(width: 28, height: 28)
                    .foregroundStyle(highlight ? .white : .accentColor)
                    .padding(8)
                    .background(highlight ? Color.accentColor : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                VStack(alignment: .leading, spacing: 2) {
                    Text(item.title)
                        .font(highlight ? .headline : .body)
                    Text(item.timeRange)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if let note = item.note {
                        Text(note)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()
            }
            .padding(.vertical, 4)
        }
    }
}

#Preview {
    NowNextView()
}
