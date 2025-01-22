//
//  File.swift
//  RPG
//
//  Created by Dominik Baki on 21.01.25.
//

import Foundation

class GoodWizard: Wizard {
    override init(name: String, healthPoints: Double) {
        super.init(name: name, healthPoints: healthPoints)
    }
    func stupor() {
        let stuporDamage: Double = 20
        healthPoints -= stuporDamage
        print("\(name) verwendet den Zauberspruch Stupor und fügt (\(BadWizard.name)(\(stuporDamage) Schadenpunkte zu.")
    }
}
