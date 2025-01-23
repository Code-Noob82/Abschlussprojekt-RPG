//
//  AttackWizard.swift
//  RPG
//
//  Created by Dominik Baki on 22.01.25.
//

import Foundation

class Animagus: Wizard {
    var tAnimagus: Animagus?
    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        super.self.name = name
        super.self.healthPoints = healthPoints
        super.self.attack = attack
        super.self.defense = defense
    }
    
    func transform() {
        if tAnimagus == nil {
            tAnimagus = Animagus(name: "Cleod", healthPoints: 100, attack: 100, defense: 100)
        }
    }
}
