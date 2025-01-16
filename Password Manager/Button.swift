//
//  Button.swift
//  Password Manager
//
//  Created by Dominik Baki on 16.01.25.
//

import Foundation

//Aufgabe 4.1 Button hinzufügen - Button definieren

struct Button {
    let title: String
    let action: () -> Void
    
    func click() {
        print("Button \(title) wurde geklickt.")
        action()
    }
}
