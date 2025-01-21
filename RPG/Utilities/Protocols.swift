//
//  Protocols.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

protocol Attack: CustomStringConvertible {
    var isAttacking: Bool { get set }
    
    func wizardSpell()
}
