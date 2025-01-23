//
//  Classes.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

class Character: CustomStringConvertible {
    var description: String {
        return "\(name) hat \(healthPoints) HP"
    }
    
    var name: String
    var healthPoints: Double
    var wizardrod: wizardrod? = nil
    var attack: Double
    var defense: Double
    
    
    init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        self.name = name
        self.healthPoints = healthPoints
        self.attack = attack
        self.defense = defense
    }
    
    func attack(ziel: Character, schaden: Double) {
        ziel.healthPoints -= schaden
        print("\(name) greift \(ziel.name) an und fügt \(schaden) Schadenspunkte zu.")
        if ziel.healthPoints <= 0 {
            print("\(ziel.name) ist besiegt!")
        }
    }
}
