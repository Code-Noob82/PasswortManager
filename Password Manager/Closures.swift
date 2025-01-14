//
//  Closures.swift
//  Password Manager
//
//  Created by Dominik Baki on 14.01.25.
//

import Foundation

//Aufgabe 2.1 Aktion definieren

let druckeBeschreibung = { () -> Void in
    print("Das ist ein Tresoreintrag.")
}

let druckeSpeicherInfo = { () -> Void in
    print ("Änderungen gespeichert!")
}

//Aufgabe 2.2 Passwort überprüfen

let passwordLaenge = { (password: String) -> () in
    if password.count >= 6 {
        print("Das Passwort ist lang genug!")
    } else {
        print ("Das Passwort ist zu kurz!")
    }
}

//Aufgabe 2.3 Filter Closure

let nameGleich = { (item: TresorItem, name: String) -> Bool in
    if item.userName == name {
        return true
    } else {
        return false
    }
}
