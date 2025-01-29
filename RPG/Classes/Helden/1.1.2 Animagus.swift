//
//  AttackWizard.swift
//  RPG
//
//  Created by Dominik Baki on 22.01.25.
//

import Foundation

class Animagus: Wizard {
    var tAnimagus: Bool = false
//    override init(name: String, healthPoints: Double, attack: Double, defense: Double) {
//        super.self.name = name
//        super.self.healthPoints = healthPoints
//        super.self.attack = attack
//        super.self.defense = defense
//    }
    
    override func attack(ziel: Character) {
        if tAnimagus == true {
            self.attack *= 1.2
        }
        
        ziel.healthPoints -= attack
        print("\(name) greift \(ziel.name) an und fügt \(attack) Schadenspunkte zu.")
        if ziel.healthPoints <= 0 {
            print("\(ziel.name) ist besiegt!")
        }
    }
        func transform() {
            tAnimagus.toggle()           // Hilfe durch Eduard
            if tAnimagus == true {
                print ("\(name) hat sich in einen Werwolf verwandelt!")
            } else {
                print ("\(name) hat sich wieder in einen Zauberer verwandelt")
            }
        }
        override func angriffsMenu(_ gegnerListe: [Antihero],_ heldenListe: [Hero]) {
            print("""
                1. Basic Attack
                2. Verwandeln
                """)
            let input = readLine()!
            switch input {
            case "1":
                self.attack(ziel: gegnerListe.randomElement()!)
            case "2":
                self.transform()
                func clawAttack(ziel: Antihero) {
                    let damage = 25.0
                    ziel.healthPoints -= damage
                    print("\(name) setzt eine Klauenattacke gegen \(ziel.name) ein und verursacht \(damage) Schadenspunkte!")
                }
            print()
            default:
            print("Ungültige Eingabe! Bitte Angriff wählen!")
                self.angriffsMenu(gegnerListe, heldenListe)
        }
    }
}
