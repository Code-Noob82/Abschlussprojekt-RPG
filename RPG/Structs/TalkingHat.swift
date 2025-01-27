//
//  TalkingHat.swift
//  RPG
//
//  Created by Dominik Baki on 25.01.25.
//

import Foundation

struct TalkingHat {
    var items: [Wizardrod] = [
        Wizardrod(name: "Tarnumhang", damagetype: "Unsichtbar", basicdamage: 50, bonusdamage: 10, multiplier: 1.5, criticalDamageChance: 1, criticalDamageMultiplier: 1.5),
        Wizardrod(name: "Schwert von Gryffindor", damagetype: "Hieb und Stich", basicdamage: 20, bonusdamage: 20, multiplier: 2, criticalDamageChance: 2, criticalDamageMultiplier: 1.5),
        Wizardrod(name: "Zahn des Basilisken", damagetype: "Giftzahn", basicdamage: 25, bonusdamage: 10, multiplier: 1.5, criticalDamageChance: 2, criticalDamageMultiplier: 1.5)
    ]
    
    mutating func menu(_ held: Hero){
        print("Welches Item willst du ausrüsten?")
        items.enumerated().forEach({print("\($0+1).\($1)")})
        
        let input: Int = Int(readLine()!) ?? 0
        if input >= 1 && input <= items.count {
            held.wizardrod = items[input-1]
            print("\(items[input-1].name) erfolreich ausgerüstet!")
            items.remove(at: input-1)
        } else {
            print("Ungültige Eingabe! Wähle eine Zahl von 1-\(items.count)!")
            menu(held)
        }
        
    }
}
