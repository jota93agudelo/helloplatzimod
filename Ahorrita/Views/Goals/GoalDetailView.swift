import SwiftUI
import SwiftData

struct GoalDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var goal: SavingsGoal
    @State private var showingContributionSheet = false

    private var sortedContributions: [Contribution] {
        goal.contributions.sorted { $0.date > $1.date }
    }

    var body: some View {
        List {
            Section {
                VStack(spacing: 16) {
                    Image(systemName: goal.iconName)
                        .font(.system(size: 44))
                        .foregroundStyle(goal.isCompleted ? .green : .accentColor)

                    Text(goal.savedAmount.asCurrency)
                        .font(.system(size: 34, weight: .bold, design: .rounded))

                    Text("de \(goal.targetAmount.asCurrency)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    ProgressView(value: goal.progress)
                        .tint(goal.isCompleted ? .green : .accentColor)

                    if goal.isCompleted {
                        Label("¡Meta cumplida!", systemImage: "party.popper.fill")
                            .font(.headline)
                            .foregroundStyle(.green)
                    } else {
                        Text("Te faltan \(goal.remainingAmount.asCurrency)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
            }

            if let deadline = goal.deadline {
                Section("Plan") {
                    LabeledContent("Fecha límite") {
                        Text(deadline, style: .date)
                    }
                    if let monthly = goal.suggestedMonthlyContribution {
                        LabeledContent("Aporte mensual sugerido") {
                            Text(monthly.asCurrency)
                                .fontWeight(.semibold)
                        }
                    }
                }
            }

            Section("Aportes") {
                if sortedContributions.isEmpty {
                    Text("Aún no hay aportes. ¡Agrega el primero!")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(sortedContributions) { contribution in
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(contribution.amount.asCurrency)
                                    .font(.body.weight(.medium))
                                if !contribution.note.isEmpty {
                                    Text(contribution.note)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            Spacer()
                            Text(contribution.date, style: .date)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .onDelete(perform: deleteContributions)
                }
            }
        }
        .navigationTitle(goal.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showingContributionSheet = true
                } label: {
                    Label("Aportar", systemImage: "plus.circle.fill")
                }
            }
        }
        .sheet(isPresented: $showingContributionSheet) {
            AddContributionView(goal: goal)
        }
    }

    private func deleteContributions(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(sortedContributions[index])
        }
    }
}
