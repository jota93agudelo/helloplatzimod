import SwiftUI
import SwiftData

@main
struct AhorritaApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Transaction.self, SavingsGoal.self, Contribution.self])
    }
}
