//
//  1.1.2 HealWizard.swift
//  RPG
//
//  Created by Dominik Baki on 22.01.25.
//

import Foundation

class Witch: Hero {
    var mana: Double
    
    override init(name: String, healthPoints: Double, attack: Double, defense: Double, status: StatusTypes) {
        self.mana = 100.0
        super.init(name: name, healthPoints: healthPoints, attack: attack, defense: defense, status: .gesund)
    }
    
    func TeamHealing(ziel: Hero, healPower: Double = 50.0) {
        if mana >= 20 { // Mana-Kosten für den Zauber
            print("Die Hexe \(name) wirkt einen Heil-Zauber auf Ihren Gefährten \(self.name) und heilt ihn um \(healPower)!")
            ziel.healthPoints += healPower
            mana -= 20
            ziel.getHP(20)
        } else {
            print("Die Hexe \(name) hat nicht genug Mana um diesen Zauber auszuführen!")
        }
    }
    
    func selfhealing(healPower: Double) {
        
    }
    override func angriffsMenu(_ gegnerListe: [Antihero], _ heldenListe: [Hero]) {
        print("""
            1. Mitspieler heilen
            2. Basic Attack
            """)
        let input = readLine()!
        switch input {
        case "1":
            self.TeamHealing(ziel: heldenListe.randomElement()!)
        case "2":
            self.attack(ziel: gegnerListe.randomElement()!)
            print()
        default:
            print("Ungültige Eingabe! Bitte Angriff wählen!")
            self.angriffsMenu(gegnerListe, heldenListe)
        }
    }
}
