//
//  Extensions.swift
//  RPG
//
//  Created by Dominik Baki on 20.01.25.
//

import Foundation

extension Hero {
    func schlachtRuf() {
        print("\nIst \(name) bereit für den Kampf?")
        print()
        Thread.sleep(forTimeInterval: 1)
    }
}
