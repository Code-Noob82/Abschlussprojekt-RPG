//
//  Structs.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

struct wizardrod {
    let damagetype: String // Zauberspruch
    let basicdamage: Double
    let bonusdamage: Double
    let multiplier: Double
    let criticalDamageChance: Int
    let criticalDamageMultiplier: Double
    
    func causesDamage() -> Double {
        let zufallszahl: Double = Double.random(in: 0...20)
        var damage = schaden + bonusdamage
        
        if zufallszahl <= criticalDamageChance {
            schaden += criticalDamageMultiplier
            print ("Kritischer Treffer!")
        }
        return schaden
    }
}
