//
//  Classes.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

class Wizard {
    var name: String
    var healthPoints: Double
    var mana: Double
    
    init(name: String, healthPoints: Double, mana: Double) {
        self.name = name
        self.healthPoints = healthPoints
        self.mana = mana
    }
    
    func wizardSpell() {
    }
}
