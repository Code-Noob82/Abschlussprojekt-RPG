//
//  Protocols.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

protocol Attacking {
    var healthPoints: Double { get set }
    var name: String { get set }
    
    func statusEffect()
    func attack(ziel: Character)
}
