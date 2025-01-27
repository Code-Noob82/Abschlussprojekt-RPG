//
//  Item.swift
//  RPG
//
//  Created by Dominik Baki on 27.01.25.
//

import Foundation

struct Item: CustomStringConvertible {
    let name: String
    let beschreibung: String
    let typ: TrankTyp
    let staerke: Int

    var description: String {
                return "\(name) (\(typ.rawValue)): \(beschreibung)\nStärke: \(staerke)"
        }
    
    func benutzen(ziel: Hero) {
            print("Benutze \(name)...")
        switch typ {
        case .heilung:
            if let ziel = ziel {
                ziel.healthPoints += staerke
                print("\(ziel.name) wurde um \(staerke) HP geheilt. Aktuelle HP: \(ziel.hp)")
            } else {
                print("Kein Ziel ausgewählt.")
            }
        }
    }
