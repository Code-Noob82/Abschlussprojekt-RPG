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
    let staerke: Double

    var description: String {
        return "\(name): \(beschreibung)\nStärke: \(staerke)"
        }
    
    func benutzen(ziel: Hero) {
          print("Benutze \(name)...")
              ziel.healthPoints += staerke
              print("\(ziel.name) wurde um \(staerke) HP geheilt. Aktuelle HP: \(ziel.healthPoints)")
      }
  }
