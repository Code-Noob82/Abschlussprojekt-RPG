//
//  File.swift
//  RPG
//
//  Created by Dominik Baki on 21.01.25.
//

import Foundation

class Hero: Character {
    
    override init(name: String, healthPoints: Double, attack: Double, defense: Double, status: StatusTypes) {
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense, status: .gesund)
    }
    override func attack(ziel: Character) {
       
        let stuporDamage: Double = 20
        print("\(name) verwendet den Zauberspruch Stupor und fügt \(ziel.name) \(stuporDamage) Schadenpunkte zu.")
        ziel.healthPoints -= stuporDamage
        print()
        Thread.sleep(forTimeInterval: 1)
    }
    
    override func getHP(_ reciveHP: Double) {
    }
    
    func angriffsMenu(_ gegnerListe: [Antihero], _ heldenListe: [Hero]){
    }
}
