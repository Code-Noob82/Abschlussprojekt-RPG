//
//  TalkingHat.swift
//  RPG
//
//  Created by Dominik Baki on 25.01.25.
//

import Foundation

struct TalkingHat {
    var items: [Item] = [
       Item(name: "Zauberstab",angriffsMult: 2, verteidigungsMult: 1, heilEffekt: 0, verwendungen: 3),
       Item(name: "Schild", angriffsMult: 1, verteidigungsMult: 0, heilEffekt: 0, verwendungen: 2),
       Item(name: "Isildurs Schwert", angriffsMult: 2, verteidigungsMult: 1, heilEffekt: 0, verwendungen: 5),
       Item(name: "Dolch", angriffsMult: 1.5, verteidigungsMult: 1, heilEffekt: 0, verwendungen: 2),
       Item(name: "Heiltrank", angriffsMult: 0, verteidigungsMult: 0, heilEffekt: 50, verwendungen: 2),
       Item(name: "Dolch", angriffsMult: 1.5, verteidigungsMult: 1, heilEffekt: 0, verwendungen: 2),
       Item(name: "Dolch", angriffsMult: 1.5, verteidigungsMult: 1, heilEffekt: 0, verwendungen: 2)
    ]
    
    
    mutating func menu(_ held: Hero){
        print("Welches Item willst du ausrüsten?")
        items.enumerated().forEach({print("\($0+1).\($1)")})
        
        var input: Int = Int(readLine()!) ?? 0
        if input >= 1 && input <= items.count {
//            held.item = items[input-1]
            print("\(items[input-1].name) erfolreich ausgerüstet!")
            items.remove(at: input-1)
        } else {
            print("Ungültige Eingabe! Wähle eine Zahl von 1-\(items.count)!")
            menu(held)
        }
        
    }
}
