import Foundation
import SwiftData

@Model
final class SavingsGoal {
    var name: String
    var targetAmount: Double
    var deadline: Date?
    var iconName: String
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \Contribution.goal)
    var contributions: [Contribution] = []

    var savedAmount: Double {
        contributions.reduce(0) { $0 + $1.amount }
    }

    var progress: Double {
        guard targetAmount > 0 else { return 0 }
        return min(savedAmount / targetAmount, 1.0)
    }

    var remainingAmount: Double {
        max(targetAmount - savedAmount, 0)
    }

    var isCompleted: Bool {
        savedAmount >= targetAmount
    }

    /// Sugerencia de aporte mensual para llegar a la meta antes de la fecha límite.
    var suggestedMonthlyContribution: Double? {
        guard let deadline, !isCompleted else { return nil }
        let months = Calendar.current.dateComponents([.month], from: .now, to: deadline).month ?? 0
        guard months > 0 else { return remainingAmount }
        return remainingAmount / Double(months)
    }

    init(name: String,
         targetAmount: Double,
         deadline: Date? = nil,
         iconName: String = "star.fill") {
        self.name = name
        self.targetAmount = targetAmount
        self.deadline = deadline
        self.iconName = iconName
        self.createdAt = .now
    }
}

@Model
final class Contribution {
    var amount: Double
    var date: Date
    var note: String
    var goal: SavingsGoal?

    init(amount: Double, date: Date = .now, note: String = "") {
        self.amount = amount
        self.date = date
        self.note = note
    }
}
