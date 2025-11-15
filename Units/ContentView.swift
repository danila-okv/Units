//
//  ContentView.swift
//  Units
//
//  Created by Danila Okunev on 15.11.25.
//

import SwiftUI

struct ContentView: View {
    @State private var conversionType = "Length"
    @State private var inputUnit = "meters"
    @State private var outputUnit = "feet"
    @State private var input = 0.0
    
    @FocusState private var inputIsFocused: Bool
    
    private var output: Double {
        if conversionType == "Temp" {
            let base: Double
            if inputUnit == "Fahrenheit" {
                base = (input - 32) * 5 / 9
            } else if inputUnit == "Kelvin" {
                base = input - 273.15
            } else {
                base = input
            }
            
            if outputUnit == "Fahrenheit" {
                return (base * 9/5) + 32
            } else if outputUnit == "Kelvin" {
                return base + 273.15
            } else {
                return base
            }
        } else {
            let base = input / multipliers[inputUnit, default: 1.0]
            let multiplier = multipliers[outputUnit, default: 1.0]
            return base * multiplier
        }
    }
    
    private let convesionTypes = ["Length", "Temp", "Time", "Volume"]
    private let conversionUnits = [
        "Length": ["meters", "kilometers", "feet", "yards", "miles"],
        "Temp": ["Celsius", "Fahrenheit", "Kelvin"],
        "Time": ["seconds", "minutes", "hours", "days"],
        "Volume": ["milliliters", "liters", "cups", "pints", "gallons"]
    ]
    
    private let multipliers: [String: Double] = [
        "meters": 1.0,
        "kilometers": 1/1000.0,
        "feet": 3.28084,
        "yards": 1.094,
        "miles": 0.000621371,
        "Celsius": 1.0,
        "Fahrenheit": 1.8,
        "Kelvin": 1.0,
        "seconds": 1.0,
        "minutes": 1.0/60.0,
        "hours": 1.0/3600.0,
        "days": 1.0/86400.0,
        "milliliters": 1.0,
        "liters": 1/1000.0,
        "cups": 0.00422675,
        "pints": 0.00211338,
        "gallons": 0.000264172
    ]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("What to convert?") {
                    Picker("Select conversion type", selection: $conversionType) {
                        ForEach(convesionTypes, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                    .onChange(of: conversionType) {
                        inputUnit = conversionUnits[conversionType]?[0] ?? ""
                        outputUnit = conversionUnits[conversionType]?[1] ?? ""
                    }
                }
                Section("Input") {
                    Picker("To convert", selection: $inputUnit) {
                        ForEach(conversionUnits[conversionType] ?? [], id: \.self) {
                            Text($0)
                        }
                    }
                    
                    TextField("To convert", value: $input, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($inputIsFocused)
                }
                
                Section("Output") {
                    Picker("Convert to", selection: $outputUnit) {
                        ForEach(conversionUnits[conversionType] ?? [], id: \.self) {
                            Text($0)
                        }
                    }
                    
                    Text(output, format: .number)
                }
            }
            .navigationTitle("Units")
            .toolbar {
                if inputIsFocused {
                    Button("Done") {
                        inputIsFocused = false
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
