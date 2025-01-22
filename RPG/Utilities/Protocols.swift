//
//  Protocols.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

protocol Attacking {
    var wizardSpell: Bool { get set }
    
    func attack()
}
