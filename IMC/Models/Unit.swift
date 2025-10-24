//
//  Unit.swift
//  IMC
//
//  Created by Fababy on 22/10/2025.
//

import Foundation

enum Unit: String, CaseIterable, Identifiable {
    case imperial
    case metric
    var id: Self { self }

    var label: String {
        switch self {
        case .imperial: "Imperial"
        case .metric: "Metric"
        }
    }

    var weightUnit: String { self == .metric ? "kg" : "lbs" }
    var heightUnit: String { self == .metric ? "cm" : "in" }

    func calculate(height: Double?, weight: Double?, type: Unit) -> String {
        guard let w = weight, let h = height else { return "0" }
        guard w > 0, h > 0 else { return "0" }

        switch type {
        case .metric:
            let heightInMeters = h / 100
            let imc = w / (heightInMeters * heightInMeters)

            return String(format: "%.02f", imc)
        case .imperial:
            let imc = (w / (h * h)) * 703
            return String(format: "%.02f", imc)
        }
    }
}
