//
//  Settings.swift
//  BreakTheWords
//
//  Created by Pauline de Mortain on 03/03/2026.
//

import SwiftUI

struct Settings: View {
    // MARK: Data (Function) In
    @Environment(\.dismiss) var dismiss    
    // MARK: Data Shared with Me
    @Bindable var game: CodeBreaker
    //@Bindable var code: Code
    
    //@State private var code: Code
    
    @State private var sliderValue: Double = 5
    
    // MARK: Action Function
    let onChoose: () -> Void
    
    var body: some View {
        NavigationStack {
            
            Text("Choose parameters")
                
            Form {
                Section("Game name") {
                    TextField("Type in...", text: $game.name)
                        .autocapitalization(.words)
                        .autocorrectionDisabled(true)
                        .onSubmit {
                            done()
                        }
                }
                
//                Section("Match markers") {
//                    Button() {
//                        game.pegMatchingChoice = .trafficLight
//                    } label: {
//                        HStack {
////                            game.pegMatchingChoice == .trafficLight ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
//                            
//                            Image(systemName: game.pegMatchingChoice == .trafficLight ? "checkmark.circle.fill" : "circle")
//                            
//                            Text("Traffic lights")
//                            Spacer()
//                            HStack {
//                                Group {
//                                    RoundedRectangle(cornerRadius: 8)
//                                        .fill(.green)
//                                    RoundedRectangle(cornerRadius: 8)
//                                        .fill(.orange)
//                                    RoundedRectangle(cornerRadius: 8)
//                                        .fill(.red)
//                                }
//                                .aspectRatio(1, contentMode: .fit)
//                                .frame(maxWidth: 40)
//                            }
//                            .frame(height: 40)
//                        }
//                    }
//                    Button() {
//                        game.pegMatchingChoice = .emoji
//                    } label: {
//                        HStack{
//                            game.pegMatchingChoice == .emoji ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
//                            Text("Emojis")
//                            Spacer()
//                            HStack {
//                                Group {
//                                    Text("✅")
//                                    Text("🔄")
//                                    Text("❌")
//                                }
//                                .font(.largeTitle)
//                                .aspectRatio(1, contentMode: .fill)
//                                .frame(maxWidth: 40)
//                            }
//                            .frame(height: 40)
//                        }
//                    }
//                }
////                Section("Word length") {
////                    Button(action: { game.wordLength = 3 }) {
////                        HStack {
////                            Image(systemName: game.wordLength == 3 ? "checkmark.circle.fill" : "circle")
////                            Text("3")
////                        }
////                    }
////                    
////                    Button(
////                        action: {
////                            game.wordLength = 3
////                        },
////                        label: {
////                            HStack {
////                                Image(systemName: game.wordLength == 3 ? "checkmark.circle.fill" : "circle")
////                                Text("3")
////                            }
////                        }
////                    )
////                    
////                    HStack {
////                        game.wordLength == 3 ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
////                        Button("3") {
////                            game.wordLength = 3
////                        }
////                    }
////                    HStack {
////                        game.wordLength == 4 ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
////                        Button("4") {
////                            game.wordLength = 4
////                        }
////                    }
////                    HStack {
////                        game.wordLength == 5 ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
////                        Button("5") {
////                            game.wordLength = 5
////                        }
////                    }
////                    HStack {
////                        game.wordLength == 6 ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
////                        Button("6") {
////                            game.wordLength = 6
////                        }
////                    }
////                }
//                
//                
                Section("Match indicators") {
                    Picker("Indicators", selection: $game.pegMatchingChoiceRawValue) {
                        Text("Colors").tag("trafficLight"/*PegMatchingChoice.trafficLight*/)
                        Text("Emojis").tag("emoji"/*PegMatchingChoice.emoji*/)
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Number of letters") {
                    Picker("Letters", selection: $game.wordLength) {
                        ForEach(3..<7) { numberOfLetters in
                            Text("\(numberOfLetters)").tag(numberOfLetters)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
//                Section("Parameters") {
//                    Picker("Match indicators", selection: $game.pegMatchingChoice) {
//                        Text("Colors").tag(PegMatchingChoice.trafficLight)
//                        Text("Emojis").tag(PegMatchingChoice.emoji)
//                    }
//                    
//                    Picker("Number of letters", selection: $game.wordLength) {
//                        ForEach(3..<7) { numberOfLetters in
//                            Text("\(numberOfLetters)").tag(numberOfLetters)
//                        }
//                    }
//                    
//                    Stepper(value: $game.wordLength, in: 3...6) {
//                        HStack {
//                            Text("Letters")
//                            Text("\(game.wordLength)")
//                                .foregroundStyle(.secondary)
//                                .frame(maxWidth: 20)
//                                .aspectRatio(1, contentMode: .fit)
//                                .overlay {
//                                    RoundedRectangle(cornerRadius: 4)
//                                        .strokeBorder(.secondary)
//                                }
//                        }
//                    }
//                    
//                    Slider(value: $sliderValue, in: 3...6, step: 1) {
//                        Text("Speed")
//                    } minimumValueLabel: {
//                        Text("3")
//                    } maximumValueLabel: {
//                        Text("6")
//                    }
//                }
            }
            .tint(.black)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
//                        dismiss()
                        done()
                    }
                }
            }
        }
    }
    
    func done() {
        // if game.isValid {
        //code.pegs = Array(repeating: "", count: game.masterCode.pegs.count)
        
        onChoose()
        dismiss()
        
        //} else {
        //    showInvalidGameAlert = true
        //}
    }
}

//extension CodeBreaker {
//var isValid: Bool {
//    !name.isEmpty && Set(pegChoices).count >= 2
//}
//}

//#Preview(traits: .swiftData) {
//    @Previewable @State var test: PegMatchingChoice = .trafficLight
//    Settings(game: CodeBreaker())
//    
//    let game = CodeBreaker()
//    Settings(game: game) {
//        print("Game name changed to \(game.name)")
//        print("Match markers changed to \(game.pegMatchingChoice)")
//        print("Word length changed to \(game.wordLength)")
//    }
//}
