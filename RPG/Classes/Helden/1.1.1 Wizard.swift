//
//  File.swift
//  RPG
//
//  Created by Dominik Baki on 21.01.25.
//

import Foundation

class Wizard: Hero {
    override init(name: String, healthPoints: Double, attack: Double, defense: Double, status: StatusTypes) {
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense, status: .gesund)
    }
    func stupor(ziel: Antihero) {
        let stuporDamage: Double = 20
            print("\(name) greift \(ziel.name) mit einen Zauberspruch an! \(ziel.name) erleidet \(stuporDamage) Schadenpunkte.")
        ziel.healthPoints -= stuporDamage
        Thread.sleep(forTimeInterval: 1)
    }
    override func angriffsMenu(_ gegnerListe: [Antihero], _ heldenListe: [Hero]) {
        print("""
            1. Zauberspruch
            2. Basic Attack
            """)
        Thread.sleep(forTimeInterval: 1)
        print()
        let input = readLine()!
        Thread.sleep(forTimeInterval: 1)
        switch input {
        case "1":
            self.stupor(ziel: gegnerListe.randomElement()!)
            Thread.sleep(forTimeInterval: 1)
        case "2":
            self.attack(ziel: gegnerListe.randomElement()!)
            Thread.sleep(forTimeInterval: 1)
            print()
        default:
            print("Ungültige Eingabe! Bitte Angriff wählen!")
            self.angriffsMenu(gegnerListe, heldenListe)
        }
    }
}
