//
//  Nagini.swift
//  RPG
//
//  Created by Dominik Baki on 23.01.25.
//

import Foundation

class Scherge: Antihero {
    let spezialAttacke: String
    
    init(spezialAttacke: String) {
        self.spezialAttacke = spezialAttacke
        super .init(name: name, healthPoints: healthPoints, attack: attack, defense: defense)
    }
}
