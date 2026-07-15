import SwiftUI
import SwiftData

struct AddTransactionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var amountText = ""
    @State private var kind: TransactionKind = .expense
    @State private var category: TransactionCategory = .otros
    @State private var date: Date = .now
    @State private var note = ""

    private var amount: Double? {
        Double(amountText.replacingOccurrences(of: ",", with: "."))
    }

    private var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty && (amount ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Tipo") {
                    Picker("Tipo", selection: $kind) {
                        ForEach(TransactionKind.allCases) { kind in
                            Text(kind.rawValue).tag(kind)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Detalles") {
                    TextField("Descripción", text: $title)
                    TextField("Monto", text: $amountText)
                        .keyboardType(.decimalPad)
                    Picker("Categoría", selection: $category) {
                        ForEach(TransactionCategory.allCases) { category in
                            Label(category.rawValue, systemImage: category.systemImage)
                                .tag(category)
                        }
                    }
                    DatePicker("Fecha", selection: $date, displayedComponents: .date)
                }

                Section("Nota (opcional)") {
                    TextField("Ej. pago de arriendo", text: $note, axis: .vertical)
                }
            }
            .navigationTitle("Nuevo movimiento")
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
        let transaction = Transaction(
            title: title.trimmingCharacters(in: .whitespaces),
            amount: amount,
            date: date,
            kind: kind,
            category: category,
            note: note
        )
        modelContext.insert(transaction)
        dismiss()
    }
}

#Preview {
    AddTransactionView()
        .modelContainer(for: [Transaction.self, SavingsGoal.self, Contribution.self], inMemory: true)
}
