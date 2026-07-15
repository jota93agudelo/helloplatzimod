import Foundation
import SwiftData

enum TransactionKind: String, Codable, CaseIterable, Identifiable {
    case income = "Ingreso"
    case expense = "Gasto"

    var id: String { rawValue }
}

enum TransactionCategory: String, Codable, CaseIterable, Identifiable {
    case salario = "Salario"
    case alimentacion = "Alimentación"
    case transporte = "Transporte"
    case vivienda = "Vivienda"
    case servicios = "Servicios"
    case salud = "Salud"
    case entretenimiento = "Entretenimiento"
    case educacion = "Educación"
    case otros = "Otros"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .salario: return "banknote"
        case .alimentacion: return "fork.knife"
        case .transporte: return "car.fill"
        case .vivienda: return "house.fill"
        case .servicios: return "bolt.fill"
        case .salud: return "cross.case.fill"
        case .entretenimiento: return "gamecontroller.fill"
        case .educacion: return "book.fill"
        case .otros: return "ellipsis.circle.fill"
        }
    }
}

@Model
final class Transaction {
    var title: String
    var amount: Double
    var date: Date
    var kindRaw: String
    var categoryRaw: String
    var note: String

    var kind: TransactionKind {
        get { TransactionKind(rawValue: kindRaw) ?? .expense }
        set { kindRaw = newValue.rawValue }
    }

    var category: TransactionCategory {
        get { TransactionCategory(rawValue: categoryRaw) ?? .otros }
        set { categoryRaw = newValue.rawValue }
    }

    /// Monto con signo: positivo para ingresos, negativo para gastos.
    var signedAmount: Double {
        kind == .income ? amount : -amount
    }

    init(title: String,
         amount: Double,
         date: Date = .now,
         kind: TransactionKind,
         category: TransactionCategory,
         note: String = "") {
        self.title = title
        self.amount = amount
        self.date = date
        self.kindRaw = kind.rawValue
        self.categoryRaw = category.rawValue
        self.note = note
    }
}
