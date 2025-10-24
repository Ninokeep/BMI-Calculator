//
//  Characteristic.swift
//  IMC
//
//  Created by Fababy on 23/10/2025.
//

import Foundation

struct Characteristic: Identifiable {
    let id = UUID()
    var height: Double?
    var weight: Double?
    var type: Unit
}
