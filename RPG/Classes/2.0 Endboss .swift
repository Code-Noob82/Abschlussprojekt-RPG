//
//  Endboos.swift
//  RPG
//
//  Created by Dominik Baki on 23.01.25.
//

import Foundation

class Endboss: Antihero {
    var schergeBeschworen = false

    func flaechenAngriff(ziele: [Hero]) {
        let schaden = 15.0 // Hier müsste nun auch der Schaden der Waffe verwendet werden
        print("\(name) setzt einen Flächenangriff ein!")
        for hero in ziele {
            hero.healthPoints -= schaden
            print("\(name) fügt \(hero.name) \(schaden) Schaden zu!")
            if hero.healthPoints <= 0 {
                print("\(hero.name) wurde durch den Flächenangriff besiegt!")
            }
        }
    }

    func beschwoereSchergen() -> Scherge {
        print("\(name) ist geschwächt und braucht Hilfe - \(name) beschwört seinen Schergen!")
        if !schergeBeschworen {
            schergeBeschworen = true
            return Scherge(spezialAttacke: "giftiger Schlangenbiss")
        }
    }
}
