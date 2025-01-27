//
//  Slytherin.swift
//  RPG
//
//  Created by Dominik Baki on 21.01.25.
//

import Foundation

class Antihero: Character {
    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense)
    }
    func attack(ziel: Character, schaden: Double) {
       
        let sectumsempraDamage: Double = 30
        healthPoints -= sectumsempraDamage
        print("\(name) verwendet den Zauberspruch Sectumsempra und fügt (\(ziel.name)(\(sectumsempraDamage) Schadenpunkte zu.")
    }
}
