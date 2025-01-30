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
        
        print("\(name) greift \(ziel.name) an und fügt \(attack) Schadenspunkte zu.")
        Thread.sleep(forTimeInterval: 1)
        ziel.healthPoints -= attack
        if ziel.healthPoints <= 0 {
            print("\(ziel.name) wurde besiegt!")
        }
    }
    func transform(ziel: Character) {
        tAnimagus.toggle()           // Hilfe durch Eduard
        if tAnimagus == true {
            print ("\(name) hat sich in einen Werwolf verwandelt!")
            Thread.sleep(forTimeInterval: 1)
            let damage: Double = 25
            print("\(name) setzt seine Klauenattacke gegen \(ziel.name) ein und verursacht \(damage) Schadenpunkte!")
            Thread.sleep(forTimeInterval: 1)
            ziel.healthPoints -= Double(damage)
            if ziel.healthPoints <= 0 {
                print("\(ziel.name) wurde besiegt!")
            }
        }
        tAnimagus = false            
        if tAnimagus == false {
            print("\(name) hat sich wieder in einen Zauberer verwandelt!")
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
            self.transform(ziel: gegnerListe.randomElement()!)
            print()
        default:
            print("Ungültige Eingabe! Bitte Angriff wählen!")
            self.angriffsMenu(gegnerListe, heldenListe)
        }
    }
}
