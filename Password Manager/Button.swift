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
    var action: () -> Void //Aufgabe 4.3 Button erweitern
    
    func click() {
        print("\(title) wurde geklickt.")
        action()
    }
    
//Aufgabe 4.3 Button erweitern
    mutating func changeAction(newAction: @escaping () -> Void){
        print("Aktion für Button \(title) wurde geändert.")
        self.action = newAction
    }
}
