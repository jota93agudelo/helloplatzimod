import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Resumen", systemImage: "chart.pie.fill")
                }

            TransactionsListView()
                .tabItem {
                    Label("Movimientos", systemImage: "list.bullet.rectangle.fill")
                }

            GoalsListView()
                .tabItem {
                    Label("Metas", systemImage: "target")
                }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Transaction.self, SavingsGoal.self, Contribution.self], inMemory: true)
}
