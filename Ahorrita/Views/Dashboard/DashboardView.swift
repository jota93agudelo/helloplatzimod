import SwiftUI
import SwiftData
import Charts

struct DashboardView: View {
    @Query(sort: \Transaction.date, order: .reverse) private var transactions: [Transaction]
    @Query(sort: \SavingsGoal.createdAt) private var goals: [SavingsGoal]

    private var balance: Double {
        transactions.reduce(0) { $0 + $1.signedAmount }
    }

    private var monthTransactions: [Transaction] {
        transactions.filter { Calendar.current.isDate($0.date, equalTo: .now, toGranularity: .month) }
    }

    private var monthIncome: Double {
        monthTransactions.filter { $0.kind == .income }.reduce(0) { $0 + $1.amount }
    }

    private var monthExpenses: Double {
        monthTransactions.filter { $0.kind == .expense }.reduce(0) { $0 + $1.amount }
    }

    private var expensesByCategory: [(category: TransactionCategory, total: Double)] {
        Dictionary(grouping: monthTransactions.filter { $0.kind == .expense }, by: { $0.category })
            .map { (category: $0.key, total: $0.value.reduce(0) { $0 + $1.amount }) }
            .sorted { $0.total > $1.total }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    balanceCard
                    monthSummary

                    if !expensesByCategory.isEmpty {
                        expensesChart
                    }

                    if !goals.isEmpty {
                        goalsSummary
                    }

                    if transactions.isEmpty && goals.isEmpty {
                        ContentUnavailableView(
                            "Comienza a organizar tus finanzas",
                            systemImage: "sparkles",
                            description: Text("Registra tu primer movimiento en la pestaña Movimientos o crea una meta de ahorro en Metas.")
                        )
                        .padding(.top, 40)
                    }
                }
                .padding()
            }
            .navigationTitle("Resumen")
            .background(Color(.systemGroupedBackground))
        }
    }

    private var balanceCard: some View {
        VStack(spacing: 8) {
            Text("Balance total")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(balance.asCurrency)
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundStyle(balance >= 0 ? Color.primary : Color.red)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var monthSummary: some View {
        HStack(spacing: 16) {
            summaryTile(title: "Ingresos del mes",
                        amount: monthIncome,
                        color: .green,
                        icon: "arrow.down.circle.fill")
            summaryTile(title: "Gastos del mes",
                        amount: monthExpenses,
                        color: .red,
                        icon: "arrow.up.circle.fill")
        }
    }

    private func summaryTile(title: String, amount: Double, color: Color, icon: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: icon)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(amount.asCurrency)
                .font(.title3.bold())
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var expensesChart: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Gastos por categoría (este mes)")
                .font(.headline)

            Chart(expensesByCategory, id: \.category) { item in
                BarMark(
                    x: .value("Monto", item.total),
                    y: .value("Categoría", item.category.rawValue)
                )
                .foregroundStyle(by: .value("Categoría", item.category.rawValue))
                .annotation(position: .trailing) {
                    Text(item.total.asCurrency)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .chartLegend(.hidden)
            .frame(height: CGFloat(expensesByCategory.count) * 44 + 20)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var goalsSummary: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Metas de ahorro")
                .font(.headline)

            ForEach(goals) { goal in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Label(goal.name, systemImage: goal.iconName)
                            .font(.subheadline.weight(.medium))
                        Spacer()
                        Text("\(Int(goal.progress * 100))%")
                            .font(.subheadline.bold())
                            .foregroundStyle(goal.isCompleted ? .green : .accentColor)
                    }
                    ProgressView(value: goal.progress)
                        .tint(goal.isCompleted ? .green : .accentColor)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    DashboardView()
        .modelContainer(for: [Transaction.self, SavingsGoal.self, Contribution.self], inMemory: true)
}
