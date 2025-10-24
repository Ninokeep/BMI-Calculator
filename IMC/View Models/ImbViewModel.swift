//
//  ImbViewModel.swift
//  IMC
//
//  Created by Fababy on 23/10/2025.
//

import Combine
import SwiftUI

class ImbViewModel: ObservableObject {
    @Published var characteristic: Characteristic = .init(type: .metric)
    @Published var unitSelected: Unit = .metric

    func resetValues() {
        characteristic.height = 0
        characteristic.weight = 0
    }

    var heightBinding: Binding<Double?> {
        Binding(get: { self.characteristic.height }, set: { self.characteristic.height = $0 })
    }

    var weightBinding: Binding<Double?> {
        Binding(get: { self.characteristic.weight }, set: { self.characteristic.weight = $0 })
    }

    var result: String {
        unitSelected.calculate(
            height: characteristic.height,
            weight: characteristic.weight,
            type: unitSelected
        )
    }
}
