//
//  Enums.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

enum StatusTypes: String {
    case gesund = "👍👍👍ist gesund👍👍👍"
    case verletzt = "😢😢😢ist verletzt😢😢😢"
    case kritisch = "😫😫😫Zustand ist kritisch😫😫😫"
    case gestorben = "💀💀💀ist gestorben💀💀💀"
}

enum TrankTyp: String, CaseIterable {
    case heilung = "kleiner Heiltrank"
    case stärkung = "starker Heiltrank"
    case mächtig = "mächtiger Heiltrank"
}
