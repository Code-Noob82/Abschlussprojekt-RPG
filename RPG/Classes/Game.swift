//
//  Game.swift
//  RPG
//
//  Created by Dominik Baki on 24.01.25.
//

import Foundation


class Game {
    var heldenListe: [Hero] = [
        Wizard(name: "Dumbledore", healthPoints: 250, attack: 300, defense: 300),
        Animagus(name: "Sirius", healthPoints: 200, attack: 250, defense: 250),
        Witch(name: "Minerva", healthPoints: 150, attack: 200, defense: 200)
    ]
    
    var gegnerListe: [Antihero] = [
        BadWizard(name: "Voldemort", healthPoints: 300, attack: 400, defense: 400),
        DeathEater(name: "Belatrix", healthPoints: 200, attack: 250, defense: 250),
        Werwolf(name:"Greyback", healthPoints: 100, attack: 100, defense: 100)
    ]
    
    var roundCounter: Int = 1
    var schergenBeschwoerung: Bool = false
    var gameOver: Bool = false
    
    func play() {
        while !gameOver {
            print("\n\nRunde \(roundCounter + 1)")
            
            if schergenBeschwoerung {
                print("Scherge von \(gegnerListe.first!.name) beschwoert!")
            }
            
            for helden in heldenListe {
                gegnerAktion(helden)
            }
        }
    }
    
    func gegnerAktion(_ gegner: Antihero){
        gegner.statusEffect()
        if gegner.status != .crucio {
            if !schergenBeschwoerung {
                if gegner is Endboss && gegner.healthPoints <= 100 {
                    let kopie = gegner as! Endboss
                    if !kopie.beschwoereSchergen() {
                        gegnerListe.append(kopie.beschwoereSchergen())
                        schergeBeschworen = true
                    }
                }
            } else {
                
                if !heldenListe.isEmpty{
                    gegner.(heldenListe)
                    heldenListe.removeAll(where: {$0.hp <= 0})
                }
            }
        } else if gegner.status == .crucio {
            gegner.status = .none
        }
        
        func heldenAktion(_ held: Held){
            print("\(held.name) ist am Zug!")
            held.statusEffekt()
            if held.status != .vereist {
                heldenMenu(held)
            } else {
                held.status = .gesund
            }
            
            gegnerListe.removeAll(where: {$0.hp <= 0})
        }
        
        func heldenMenu(_ held: Hero){
            print("Was will \(held.name) tun?")
            print("[1] Angriff")
            print("[2] Tasche nutzen")
            let input = readLine()!
            switch input {
            case "1":
                Hero.angriffsMenu(gegnerListe,heldenListe)
            case "2":
                tasche.menu(held)
                print()
            default:
                print("Ungültige Eingabe! Bitte Angriff oder Tasche wählen!")
                heldenMenu(held)
            }
        }
    }
    
    func gameOverF(){
        if gegnerListe.isEmpty || heldenListe.isEmpty {
            print("### GAME OVER! ###")
            gameOver = true
            // Programm wird gestoppt:
            print("Tschau.................")
            exit(0)
        }
        
    }
}

