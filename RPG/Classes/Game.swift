//
//  Game.swift
//  RPG
//
//  Created by Dominik Baki on 24.01.25.
//

import Foundation


class Game {
    var heldenListe: [Hero] = [
        Wizard(name: "Dumbledore", healthPoints: 250, attack: 50, defense: 300, status: .gesund),
        Animagus(name: "Sirius", healthPoints: 200, attack: 50, defense: 250, status: .gesund),
        Witch(name: "Minerva", healthPoints: 300, attack: 20, defense: 200, status: .gesund)
    ]
    
    var gegnerListe: [Antihero] = [
        Endboss(name: "Voldemort", healthPoints: 250, attack: 80, defense: 400, status: .gesund)
    ]
    
    var roundCounter: Int = 0
    var schergenBeschwoerung: Bool = false
    var gameOver: Bool = false
    
    func play() {
        while !gameOver {
            print("#########\n \nRunde \(roundCounter + 1)\n\n#########")
            roundCounter += 1
            for held in heldenListe {
                held.schlachtRuf()
                heldenAktion(held)
                gegnerListe.removeAll(where: {$0.healthPoints <= 0})
                gameOverF()
            }
            for antihero in gegnerListe {
                gegnerAktion(antihero)
                heldenListe.removeAll(where: {$0.healthPoints <= 0})
                gameOverF()
            }
        }
    }
    
    func gegnerAktion(_ gegner: Antihero){
        gegner.statusEffect()
        Thread.sleep(forTimeInterval: 1)
        if gegner.status != .gestorben {
            if !schergenBeschwoerung {
                if gegner is Endboss && gegner.healthPoints <= 130 {
                    let kopie = gegner as! Endboss
                    if !schergenBeschwoerung {
                        let scherge = kopie.beschwoereSchergen()
                        gegnerListe.append(scherge)
                        schergenBeschwoerung = true
                    }
                }
            }
                    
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
                            let randomZahl = Int.random(in: 1...2)
                            let kopie = gegner as! Scherge
                            switch randomZahl {
                            case 1: kopie.attack(ziel: heldenListe.randomElement()!)
                            case 2: kopie.schlangenbiss(ziel: heldenListe.randomElement()!)
                            default: break
                                
                            }
                        }
                    }
                
                
            }
    }

    func heldenAktion(_ held: Hero){
            held.statusEffect()
            Thread.sleep(forTimeInterval: 1)
            print("\n\(held.name) kann den Gegner angreifen!\n")
            Thread.sleep(forTimeInterval: 1)
        //            if held.status != .vereist {
        //                heldenMenu(held)
        //            } else {
        //                held.status = .gesund
        //            }
        //
        //            gegnerListe.removeAll(where: {$0.hp <= 0})
        //        }
    
    
            print("Was soll \(held.name) tun? Wähle eine Aktion!\n")
            print("[1] Gegner angreifen")
            print("[2] Tasche nutzen")
            print()
            let input = readLine()!
            switch input {
            case "1":
                held.angriffsMenu(gegnerListe,heldenListe)
            case "2":
//                tasche.menu(held)
                print()
            default:
                print("Ungültige Eingabe! Bitte Angreifen oder Tasche wählen!")
//                heldenMenu(held)
            }
        }
    
    
    func gameOverF(){
        if gegnerListe.isEmpty || heldenListe.isEmpty {
            gameOver = true
            // Programm wird gestoppt:
            print("### GAME OVER! ###")
            exit(0)
        }
    }
}

