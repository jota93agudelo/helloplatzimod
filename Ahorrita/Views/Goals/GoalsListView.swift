import SwiftUI
import SwiftData

struct GoalsListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \SavingsGoal.createdAt) private var goals: [SavingsGoal]
    @State private var showingAddSheet = false

    var body: some View {
        NavigationStack {
            Group {
                if goals.isEmpty {
                    ContentUnavailableView(
                        "Sin metas de ahorro",
                        systemImage: "target",
                        description: Text("Crea tu primera meta con el botón + y empieza a ahorrar con propósito.")
                    )
                } else {
                    List {
                        ForEach(goals) { goal in
                            NavigationLink(value: goal) {
                                GoalRow(goal: goal)
                            }
                        }
                        .onDelete(perform: deleteGoals)
                    }
                }
            }
            .navigationTitle("Metas de ahorro")
            .navigationDestination(for: SavingsGoal.self) { goal in
                GoalDetailView(goal: goal)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Agregar meta")
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddGoalView()
            }
        }
    }

    private func deleteGoals(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(goals[index])
        }
    }
}

struct GoalRow: View {
    let goal: SavingsGoal

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Label(goal.name, systemImage: goal.iconName)
                    .font(.body.weight(.medium))
                Spacer()
                if goal.isCompleted {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.green)
                }
            }

            ProgressView(value: goal.progress)
                .tint(goal.isCompleted ? .green : .accentColor)

            HStack {
                Text("\(goal.savedAmount.asCurrency) de \(goal.targetAmount.asCurrency)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                if let deadline = goal.deadline {
                    Text(deadline, style: .date)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    GoalsListView()
        .modelContainer(for: [Transaction.self, SavingsGoal.self, Contribution.self], inMemory: true)
}
