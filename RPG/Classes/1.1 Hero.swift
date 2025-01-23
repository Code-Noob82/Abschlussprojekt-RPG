//
//  File.swift
//  RPG
//
//  Created by Dominik Baki on 21.01.25.
//

import Foundation

class Hero: Character {
    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense)
    }
    func attack() {
        super.attack(ziel: Antihero, schaden: attack(ziel: <#T##Character#>, schaden: <#T##Double#>))
        
        let stuporDamage: Double = 20
        healthPoints -= stuporDamage
        print("\(name) verwendet den Zauberspruch Stupor und fügt (\(Antihero)(\(stuporDamage) Schadenpunkte zu.")
    }
}
