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
    var wizardrod: Wizardrod? = nil
    var status: StatusTypes = .none
    var attack: Double
    var defense: Double
    var burnCounter = 2
    var stoneCounter = 2
    
    
    init(name: String, healthPoints: Double, attack: Double, defense: Double) {
        self.name = name
        self.healthPoints = healthPoints
        self.attack = attack
        self.defense = defense
    }
    
    func statusEffect() {
        switch status {
        case .none:
            print ("\(name) ist \(status)!")
            return
        case .crucio:
            print ("\(name) ist \(status)!")
            fluchEffect()
        case .incendio:
            print ("\(name) ist \(status)!")
            burnEffect()
        case .expelliarmus:
            print ("\(name) \(status)!")
            print ("\(name) ist entwaffnet 🥢🥢🥢 und kann nicht mehr angreifen!")
        case .petrificusTotalus:
            print ("\(name) ist \(status)!")
            stoneEffect()
        default:
            print ("\(name) ist \(status)!")
        }
    }
    
    func attack(ziel: Character) {
        if status != .crucio {                                                          // wie füge ich hier die anderen cases ein?
            print ("\(self.name) greift \(ziel.name) (\(ziel.healthPoints) HP) an!")
            let schaden: Double = attack - ziel.defense
            ziel.healthPoints -= schaden
            if ziel.healthPoints <= 0 {
                print ("\(ziel.name) scheidet aus dem Spiel aus!")
            }
        } else {
            status = .none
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
            status = .none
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
