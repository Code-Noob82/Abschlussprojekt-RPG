//
//  AttackWizard.swift
//  RPG
//
//  Created by Dominik Baki on 22.01.25.
//

import Foundation

class Animagus: Wizard {
    var tAnimagus: Bool = false
    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        super.self.name = name
        super.self.healthPoints = healthPoints
        super.self.attack = attack
        super.self.defense = defense
    }
    
    override func attack(ziel: Character) {
        if tAnimagus == true {
            self.attack *= 2
            
        }
        
        ziel.healthPoints -= defense
        print("\(name) greift \(ziel.name) an und fügt \(defense) Schadenspunkte zu.")
        if ziel.healthPoints <= 0 {
            print("\(ziel.name) ist besiegt!")
        }
    }
        func transform() {
            tAnimagus.toggle()           // Hilfe durch Eduard
            if tAnimagus == true {
                print ("\(name) hat sich in einen Hund verwandelt!")
            } else {
                print ("\(name) hat sich wieder in einen Zauberer verwandelt")
            }
        }

}
