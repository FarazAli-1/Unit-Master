//
//  ContentView.swift
//  Unit Convertor
//
//  Created by Faraz Ali on 18/08/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var inputUnit = "Meters"
    @State private var outputUnit = "Meters"
    @State private var inputValue: Double = 0
    let units: [String] = ["Meters", "Kilometers", "Feet", "Yards"," Miles"]
    
    
    var convertedValue: Double {
        
        let baseUnit: Double
        var outputValue: Double = 0
        
        if inputUnit == "Kilometers" {
            baseUnit = inputValue * 1000
        }
        else if inputUnit == "Feet" {
            baseUnit = inputValue * 0.3048
        }
        else if inputUnit == "Yards" {
            baseUnit = inputValue * 0.9144
        }
        else if inputUnit == "Miles" {
            baseUnit = inputValue * 1609.34
        }
        else {
            baseUnit = inputValue
        }
        
        
        if outputUnit == "Kilometers" {
            outputValue = baseUnit / 1000
        }
        else if outputUnit == "Feet" {
            outputValue = baseUnit / 0.3048
        }
        else if outputUnit == "Yards" {
            outputValue = baseUnit / 0.9144
        }
        else if outputUnit == "Miles" {
            outputValue = baseUnit / 1609.34
        }
        else {
            outputValue = baseUnit
        }
        
        
        return outputValue
    }
    
    
    
    var body: some View {
        
   
        Form {
            Section(header: Text("Input")) {
                Picker("Select a Unit", selection: $inputUnit){
                    ForEach (units, id: \.self){
                        Text($0)
                    }
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            
            Section(header: Text("Output")) {
                Picker("Select a Unit", selection: $outputUnit){
                    ForEach (units, id: \.self){
                        Text($0)
                    }
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            
            Section("Enter your input value"){
                TextField("Value", value: $inputValue, format: .number)
            }
            
            Section("Your Output is"){
                Text(convertedValue, format: .number)
            }
            
        }
    }
}

#Preview {
    ContentView()
}
