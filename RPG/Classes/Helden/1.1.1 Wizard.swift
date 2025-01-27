//
//  File.swift
//  RPG
//
//  Created by Dominik Baki on 21.01.25.
//

import Foundation

class Wizard: Hero {
    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense)
    }
    func stupor(ziel: Antihero) {
        let stuporDamage: Double = 20
        ziel.healthPoints -= stuporDamage
        print("\(name) verwendet den Zauberspruch Stupor und fügt dem Gegner \(stuporDamage) Schadenpunkte zu.")
    }
    override func angriffsMenu(_ gegnerListe: [Antihero], _ heldenListe: [Hero]) {
        print("""
            1. Zauber Stupor
            2. Basic Attack
            """)
        let input = readLine()!
        switch input {
        case "1":
            self.stupor(ziel: gegnerListe.randomElement()!)
        case "2":
            self.attack(ziel: gegnerListe.randomElement()!)
            print()
        default:
            print("Ungültige Eingabe! Bitte Angriff wählen!")
            self.angriffsMenu(gegnerListe, heldenListe)
        }
    }
}
