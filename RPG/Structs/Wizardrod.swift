//
//  Structs.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

struct Wizardrod: CustomStringConvertible {
    var description: String {
        return "Der Zauberstab mit dem Namen \(name) hat \(damagetype) als Schadenart und verursacht \(basicdamage) bis \(basicdamage + bonusdamage) Schaden.\nKritische Treffer haben eine \(criticalDamageChance) %ige Chance und erhöhen den Schaden um \(criticalDamageMultiplier) Mal.\n"
    }
    let name: String
    let damagetype: String // Zauberspruch
    let basicdamage: Double
    let bonusdamage: Double
    let multiplier: Double
    let criticalDamageChance: Int
    let criticalDamageMultiplier: Double
    
    func causesDamage() -> Double {
        let zufallszahl: Int = Int.random(in: 0...20)
        var damage = basicdamage + bonusdamage
        
        if zufallszahl <= criticalDamageChance {
            damage += criticalDamageMultiplier
            print ("Kritischer Treffer!")
        }
        return damage
    }
}
