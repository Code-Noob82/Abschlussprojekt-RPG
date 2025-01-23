//
//  File.swift
//  RPG
//
//  Created by Dominik Baki on 21.01.25.
//

import Foundation

class Wizard: Character {
    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense)
    }
    func stupor() {
        let stuporDamage: Double = 20
        healthPoints -= stuporDamage
        print("\(name) verwendet den Zauberspruch Stupor und fügt (\(BadWizard.name)(\(stuporDamage) Schadenpunkte zu.")
    }
}
