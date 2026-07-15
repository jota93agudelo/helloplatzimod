import SwiftUI
import SwiftData

struct AddContributionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let goal: SavingsGoal

    @State private var amountText = ""
    @State private var date: Date = .now
    @State private var note = ""

    private var amount: Double? {
        Double(amountText.replacingOccurrences(of: ",", with: "."))
    }

    private var isValid: Bool {
        (amount ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Aporte a \(goal.name)") {
                    TextField("Monto", text: $amountText)
                        .keyboardType(.decimalPad)
                    DatePicker("Fecha", selection: $date, displayedComponents: .date)
                    TextField("Nota (opcional)", text: $note)
                }

                if let suggested = goal.suggestedMonthlyContribution {
                    Section {
                        Button("Usar aporte sugerido (\(suggested.asCurrency))") {
                            amountText = String(format: "%.2f", suggested)
                        }
                    }
                }
            }
            .navigationTitle("Nuevo aporte")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") { save() }
                        .disabled(!isValid)
                }
            }
        }
    }

    private func save() {
        guard let amount else { return }
        let contribution = Contribution(amount: amount, date: date, note: note)
        contribution.goal = goal
        modelContext.insert(contribution)
        dismiss()
    }
}
