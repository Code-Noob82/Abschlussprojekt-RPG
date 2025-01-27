//
//  Enums.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

enum StatusTypes: String {
    case none = "👍👍👍ist gesund👍👍👍"
    case crucio = "😫😫😫ist mit dem Crucio verflucht😫😫😫"
    case incendio = "🔥🔥🔥wird mit einem Feuerstrahl verbrannt🔥🔥🔥"
    case expelliarmus = "🥢🥢🥢wurde durch den Expelliarmus entwaffnet🥢🥢🥢"
    case petrificusTotalus = "🗿🗿🗿 mit dem Petrificus Totalus verflucht🗿🗿🗿"
}

enum TrankTyp: String, CaseIterable {
    case heilung = "Heiltrank"
}
