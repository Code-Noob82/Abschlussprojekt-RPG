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
    override func attack(ziel: Character) {
       
        let stuporDamage: Double = 20
        healthPoints -= stuporDamage
        print("\(name) verwendet den Zauberspruch Stupor und fügt (\(ziel.name)(\(stuporDamage) Schadenpunkte zu.")
    }
    
    override func getHP(_ reciveHP: Double) {
        <#code#>
    }
    
    func angriffsMenu(_ gegnerListe: [Gegner], _ heldenListe: [Held]){
    }
}
