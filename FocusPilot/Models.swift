import Foundation

struct ScheduleItem: Identifiable {
    let id = UUID()
    let title: String
    let timeRange: String
    let icon: String
    let note: String?
}

// Sample data to make the UI feel real during prototyping
enum SampleData {
    static let now = ScheduleItem(
        title: "Focus: Q3 deck",
        timeRange: "25:00 left",
        icon: "hourglass",
        note: "Outline slides 1-3"
    )

    static let next = ScheduleItem(
        title: "Daily stand-up",
        timeRange: "10:00-10:15",
        icon: "person.2",
        note: "Join link ready"
    )

    static let later: [ScheduleItem] = [
        ScheduleItem(title: "Client call", timeRange: "11:00-12:00", icon: "phone", note: "Review brief"),
        ScheduleItem(title: "Deep work", timeRange: "14:00-15:30", icon: "brain.head.profile", note: "Draft sections A-B"),
        ScheduleItem(title: "1:1", timeRange: "16:30-17:00", icon: "person", note: nil)
    ]

    static let exitChecklist = ["Bag", "Laptop", "Wallet", "ID", "Phone", "Keys", "Towel", "Sheets"]
}
