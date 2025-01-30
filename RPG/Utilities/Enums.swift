//
//  Enums.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

enum StatusTypes: String {
    case gesund = "Der Kampfzustand ist 👍👍👍"
    case verletzt = "Der Kampfzustand ist 😢😢😢"
    case kritisch = "Der Kampfzustand ist 😫😫😫"
    case gestorben = "💀💀💀Gestorben💀💀💀"
}

enum TrankTyp: String, CaseIterable {
    case heilung = "kleiner Heiltrank"
    case stärkung = "starker Heiltrank"
    case mächtig = "mächtiger Heiltrank"
}
