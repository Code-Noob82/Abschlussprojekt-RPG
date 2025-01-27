//
//  Game.swift
//  RPG
//
//  Created by Dominik Baki on 24.01.25.
//

import Foundation


class Game {
    var heldenListe: [Hero] = [
        Wizard(name: "Dumbledore", healthPoints: 250, attack: 50, defense: 300),
        Animagus(name: "Sirius", healthPoints: 200, attack: 50, defense: 250),
        Witch(name: "Minerva", healthPoints: 300, attack: 20, defense: 200)
    ]
    
    var gegnerListe: [Antihero] = [
        Endboss(name: "Voldemort", healthPoints: 500, attack: 80, defense: 400)
    ]
    
    var roundCounter: Int = 0
    var schergenBeschwoerung: Bool = false
    var gameOver: Bool = false
    
    func play() {
        while !gameOver {
            print("\n\nRunde \(roundCounter + 1)")
            roundCounter += 1
            for held in heldenListe {
                heldenAktion(held)
            }
            for antihero in gegnerListe {
                gegnerAktion(antihero)
            }
            gameOverF()
        }
    }
    
    func gegnerAktion(_ gegner: Antihero){
        gegner.statusEffect()
        if gegner.status != .crucio {
            if !schergenBeschwoerung {
                if gegner is Endboss && gegner.healthPoints <= 100 {
                    let kopie = gegner as! Endboss
                    if !schergenBeschwoerung {
                        let scherge = kopie.beschwoereSchergen()
                        gegnerListe.append(scherge)
                        schergenBeschwoerung = true
                    }
                }else {
                    
                    if !heldenListe.isEmpty{
                        
                        if gegner is Endboss && gegner.healthPoints >= 0 {
                            let randomZahl = Int.random(in: 1...2)
                            let kopie = gegner as! Endboss
                            switch randomZahl {
                            case 1: kopie.flaechenAngriff(ziele: heldenListe)
                            case 2: kopie.attack(ziel: heldenListe.randomElement()!)
                            default: break
                                
                            }
                        }
                        if gegner is Scherge && gegner.healthPoints >= 0 {
                            let randomZahl = 1
                            let kopie = gegner as! Scherge
                            switch randomZahl {
                            case 1: kopie.attack(ziel: heldenListe.randomElement()!)
                            default: break
                                
                            }
                        }
                        heldenListe.removeAll(where: {$0.healthPoints <= 0})
                    }
                }
                
            }
        }
    }
    func heldenAktion(_ held: Hero){
        print("\(held.name) ist am Zug!")
        //            held.statusEffekt()
        //            if held.status != .vereist {
        //                heldenMenu(held)
        //            } else {
        //                held.status = .gesund
        //            }
        //
        //            gegnerListe.removeAll(where: {$0.hp <= 0})
        //        }
    
    
            print("Was will \(held.name) tun?")
            print("[1] Angriff")
            print("[2] Tasche nutzen")
            let input = readLine()!
            switch input {
            case "1":
                held.angriffsMenu(gegnerListe,heldenListe)
            case "2":
//                tasche.menu(held)
                print()
            default:
                print("Ungültige Eingabe! Bitte Angriff oder Tasche wählen!")
//                heldenMenu(held)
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

