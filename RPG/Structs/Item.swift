//
//  Item.swift
//  RPG
//
//  Created by Dominik Baki on 27.01.25.
//

import Foundation


struct Item: CustomStringConvertible {
    var description: String {
        return "\(name)\n- \(angriffsMult) Angriffsmultiplikator, \(verteidigungsMult) Verteidigungswert, Heileffekt: \(heilEffekt), hält für \(verwendungen) Interaktionen."
    }
    
    let name: String
    let angriffsMult: Double
    let verteidigungsMult: Double
    let heilEffekt: Double
    // jede Runde gibt es einen Verschleiß, das Item ist verwendungen Runden nutzbar.
    var verwendungen: Int {
        didSet {
            print("Item \(name) ist noch \(verwendungen) Runden nutzbar!")
        }
    }
    
    mutating func verschleiss(){
        verwendungen -= 1
    }
}
