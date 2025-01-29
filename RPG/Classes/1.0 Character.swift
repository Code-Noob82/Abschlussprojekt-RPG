//
//  Classes.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

class Character: CustomStringConvertible, Attacking {
    var description: String {
        return "\(name) hat \(healthPoints) HP"
    }
    
    var name: String
    var healthPoints: Double {
        didSet { // Überprüft, ob die HP sich geändert haben und ob der Held noch am Leben ist
            if healthPoints != oldValue && healthPoints > 0{
                status = .verletzt
                print ("\(name) hat noch \(self.healthPoints) HP")
            } else if healthPoints <= 0{
                status = .gestorben
                    print("\(name) ist leider gestorben")
                   }
               }
           }
    var status: StatusTypes
    var attack: Double
    var defense: Double
    var burnCounter = 2
    var stoneCounter = 2
    
    
    init(name: String, healthPoints: Double, attack: Double, defense: Double, status: StatusTypes) {
        self.name = name
        self.healthPoints = healthPoints
        self.status = StatusTypes.gesund
        self.attack = attack
        self.defense = defense
    }
    
    func statusEffect() {
        switch status {
        case .gesund:
            print ("\(name) \(status.rawValue)!")
            return
        case .verletzt:
            print ("\(name) \(status.rawValue)!")
            print ("\(name) hat noch \(self.healthPoints) HP")
        case .kritisch:
            print ("\(name) \(status.rawValue)!")
        default:
            print ("\(name) \(status.rawValue)!")
        }
    }
    
    func attack(ziel: Character) {
        if status != .gestorben {
            print ("\(self.name) greift \(ziel.name) an! ⚔️ \(ziel.name) hat noch \(ziel.healthPoints)")
            let schaden: Double = attack - ziel.defense
            ziel.healthPoints -= schaden
            if ziel.healthPoints <= 0 {
                print ("\(ziel.name) scheidet aus dem Spiel aus!")
            }
        } else {
            status = .gesund
            statusEffect()
        }
    }
    
    func fluchEffect() {
        if healthPoints > 20 {
            print ("\(self.name) leidet unter dem Cruciatus-Fluch und verliert 10% seiner HP!")
            healthPoints *= 0.9
            print ("\(self.name) hat jetzt nur noch \(self.healthPoints) HP!")
            statusEffect()
        } else {
            print ("\(self.name) ist nicht mehr verflucht!")
            status = .gesund
            statusEffect()
        }
    }
    
    func burnEffect() {
        print ("🔥🔥🔥\(self.name) steht in Flammen🔥🔥🔥!")
        if burnCounter > 0 {
            healthPoints -= 10
            burnCounter -= 1
            print ("🔥🔥🔥\(self.name) steht noch \(self.burnCounter) Runde(n) in Flammen🔥🔥🔥!")
        }
    }
    
    func stoneEffect() {
        print ("🪨🪨🪨\(self.name) ist zu Stein erstarrt🪨🪨🪨!")
        if stoneCounter > 0 {
            healthPoints -= 10
            stoneCounter -= 1
            print ("🪨🪨🪨\(self.name) ist noch \(self.stoneCounter) Runde(n) versteinert🪨🪨🪨!")
        }
    }
    
    func getHP(_ reciveHP: Double){
        self.healthPoints += reciveHP
        print("\(self.name) hat jetzt \(self.healthPoints) HP!")
    }
}
