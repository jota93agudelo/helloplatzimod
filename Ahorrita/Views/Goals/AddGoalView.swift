import SwiftUI
import SwiftData

struct AddGoalView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var targetText = ""
    @State private var hasDeadline = false
    @State private var deadline: Date = Calendar.current.date(byAdding: .month, value: 6, to: .now) ?? .now
    @State private var iconName = "star.fill"

    private let icons = [
        "star.fill", "airplane", "house.fill", "car.fill", "graduationcap.fill",
        "gift.fill", "heart.fill", "laptopcomputer", "gamecontroller.fill", "umbrella.fill"
    ]

    private var target: Double? {
        Double(targetText.replacingOccurrences(of: ",", with: "."))
    }

    private var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && (target ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Meta") {
                    TextField("Nombre (ej. Viaje a la playa)", text: $name)
                    TextField("Monto objetivo", text: $targetText)
                        .keyboardType(.decimalPad)
                }

                Section("Fecha límite") {
                    Toggle("Definir fecha límite", isOn: $hasDeadline.animation())
                    if hasDeadline {
                        DatePicker("Fecha", selection: $deadline, in: Date.now..., displayedComponents: .date)
                    }
                }

                Section("Icono") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 12) {
                        ForEach(icons, id: \.self) { icon in
                            Button {
                                iconName = icon
                            } label: {
                                Image(systemName: icon)
                                    .font(.title3)
                                    .frame(width: 44, height: 44)
                                    .background(iconName == icon ? Color.accentColor.opacity(0.2) : Color.clear)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .overlay {
                                        if iconName == icon {
                                            RoundedRectangle(cornerRadius: 10)
                                                .stroke(Color.accentColor, lineWidth: 2)
                                        }
                                    }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Nueva meta")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Crear") { save() }
                        .disabled(!isValid)
                }
            }
        }
    }

    private func save() {
        guard let target else { return }
        let goal = SavingsGoal(
            name: name.trimmingCharacters(in: .whitespaces),
            targetAmount: target,
            deadline: hasDeadline ? deadline : nil,
            iconName: iconName
        )
        modelContext.insert(goal)
        dismiss()
    }
}

#Preview {
    AddGoalView()
        .modelContainer(for: [Transaction.self, SavingsGoal.self, Contribution.self], inMemory: true)
}
