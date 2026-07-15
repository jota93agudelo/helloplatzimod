import Foundation

enum CurrencyFormatter {
    static let shared: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = .current
        formatter.maximumFractionDigits = 2
        return formatter
    }()

    static func string(from value: Double) -> String {
        shared.string(from: NSNumber(value: value)) ?? "\(value)"
    }
}

extension Double {
    var asCurrency: String {
        CurrencyFormatter.string(from: self)
    }
}
