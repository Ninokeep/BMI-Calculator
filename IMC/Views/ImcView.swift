//
//  ImvView.swift
//  IMC
//
//  Created by Fababy on 22/10/2025.
//

import SwiftUI

struct ImcView: View {
    @FocusState private var isHeightTextFieldFocused: Bool
    @FocusState private var isWeightTextFieldFocused: Bool
    @StateObject private var viewModel = ImbViewModel()

    var body: some View {
        Text("Calculate your IMC").frame(maxWidth: .infinity, alignment: .leading).padding(.horizontal).font(.title)
        Form {
            Section("Choose your unit system") {
                Picker("Select Unit", selection: $viewModel.unitSelected) {
                    Text("Metric").tag(Unit.metric)
                    Text("Imperial").tag(Unit.imperial)
                }
                .onChange(of: viewModel.unitSelected) {
                    viewModel.resetValues()
                }
                .pickerStyle(.segmented)
            }

            Section("Enter your informations") {
                LabeledContent("") {
                    HStack {
                        TextField(
                            "0",
                            value: viewModel.heightBinding,
                            format: .number
                        )
                        .onChange(of: isHeightTextFieldFocused) { isFocused in
                            if isFocused && viewModel.characteristic.height == 0 {
                                viewModel.characteristic.height = nil
                            }
                        }
                        .focused($isHeightTextFieldFocused)
                        .keyboardType(.decimalPad).submitLabel(.next)
                        Text(viewModel.unitSelected.heightUnit)
                    }
                }

                LabeledContent("") {
                    HStack {
                        TextField(
                            "0",
                            value: viewModel.weightBinding,
                            format: .number
                        ).onChange(of: isWeightTextFieldFocused) { isFocused in
                            if isFocused && viewModel.characteristic.weight == 0 {
                                viewModel.characteristic.weight = nil
                            }
                        }
                        .focused($isWeightTextFieldFocused)
                        .keyboardType(.decimalPad).submitLabel(.done)
                        Text(viewModel.unitSelected.weightUnit)
                    }
                }
            }
            Section("Your imc") {
                Text(
                    viewModel.result
                )
            }
        }
        .onTapGesture {
            isHeightTextFieldFocused = false
            isWeightTextFieldFocused = false
        }
    }
}

#Preview {
    ImcView()
}
