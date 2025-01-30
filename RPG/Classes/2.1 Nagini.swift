//
//  Nagini.swift
//  RPG
//
//  Created by Dominik Baki on 23.01.25.
//

import Foundation

class Scherge: Antihero {
//    let spezialAttacke: String
//    
//    init(spezialAttacke: String, name: String, healthPoints: Int, attack: Int, defense: Int) {
//        self.spezialAttacke = spezialAttacke
//        super .init(name: name, healthPoints: Double(healthPoints), attack: Double(attack), defense: Double(defense))
//    }
    func schlangenbiss(ziel: Character) {
        let schlangenbissDamage: Double = 30
        print("\(name) verwendet Schlangenbiss und fügt (\(ziel.name)(\(schlangenbissDamage) Schadenpunkte zu.")
        ziel.healthPoints -= schlangenbissDamage
    }
}
