//
//  TresorItem.swift
//  Password Manager
//
//  Created by Dominik Baki on 13.01.25.
//

import Foundation

// 1.2 TresorItem modellieren

struct TresorItem: Identifiable, CustomStringConvertible {
    let id: UUID = UUID()// Eindeutige ID für das Tresor-Item
    let website: String
    let userName: String
    let pw: String

    var description: String {
        return "Für ID: \(id), wurde folgende Website: \(website), mit folgendem Benutzername: \(userName), und Passwort: \(pw) gespeichert."
    }
    
    // 2.1 Ausführ-Funktion
    func fuehreAus(aktion: () -> Void) {
        print ("Ausführung der Aktion gestartet...")
        aktion()
    }
    
    // 4.2 Erreichbarkeit der Webseite mit Callback
    func checkWebsite(completion: (Bool) -> Void) {
        print("....Teste \(website)")
        sleep(1)
        let isWebsiteValid = Bool.random()
        completion(isWebsiteValid)
    }
}
