//
//  1.1.2 HealWizard.swift
//  RPG
//
//  Created by Dominik Baki on 22.01.25.
//

import Foundation

class Witch: Hero {
    var mana: Double
    
    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        self.mana = 100.0
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense)
    }
    
    func TeamHealing(ziel: Hero, healPower: Double) {
        if mana >= 20 { // Mana-Kosten für den Zauber
            print("Die Hexe \(name) wirkt einen Heil-Zauber auf Ihren Gefährten \(self.name) und heilt ihn um \(healPower)!")
            ziel.healthPoints += healPower
            mana -= 20
            ziel.getHP(20)
        } else {
            print("Die Hexe \(name) hat nicht genug Mana um diesen Zauber auszuführen!")
        }
    }
    
    func selfhealing(ziel: Witch, healPower: Double) {
        
    }
}
