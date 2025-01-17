//
//  Tresor.swift
//  Password Manager
//
//  Created by Dominik Baki on 13.01.25.
//

import Foundation

//Aufgabe 1.3 Tresor anlegen

class Tresor {
    private var masterPassword: String // Masterpasswort (privat)
    var items: [TresorItem] = []
    
    init(masterPassword: String) {
        self.masterPassword = masterPassword
    }
    
    func addItem(_ item: TresorItem) {
        items.append(item)
        print("Eintrag erfolgreich hinzugefügt!")
    }
    
    func printAllItems(password: String){
        if password == masterPassword {
            print("Alle Passwörter:")
            for item in items {
                print("""
                          ID: \(item.id)
                     Website: \(item.website)
                    UserName: \(item.userName)
                    Passwort: \(item.pw)
                    """)
                
                // 4.2 Erreichbarkeit der Webseite mit Callback
                print ("--------------------")
                print ("Starte Überprüfung für \(item.website)...")
                item.checkWebsite { if $0 {
                    print("Die Website ist erreichbar!")
                    print ("--------------------")
                }else{
                    print("Die Website ist nicht erreichbar!")
                    print ("--------------------")} }
                    
            }
        }else {
            print("Falsches Passwort!")
        }
    }
    //Aufgabe 1.4 Methode um neue Items zu erstellen.
    func createNewItem() -> TresorItem {
        print ("Bitte gib deinen Benutzer Namem ein:")
        let userName = readLine()!
        print ("Bitte gib deine Website ein:")
        let website = readLine()!
        print ("Bitte gib dein Passwort ein:")
        let pw = readLine()!
        print ("Passwort wiederholen:") // Aufgabe 1.6
        let pw2 = readLine()!
        if pw != pw2 {
            print("Passwörter stimmen nicht überein!")
            exit(0)
        }else {
            _ = UUID()  // BONUS
            return TresorItem(website: website, userName: userName, pw: pw)
        }
    }
    //Aufgabe 1.5 Menü im Tresor aufsetzten.
    func menu() {
        print("""
            [1] Passwort hinzufügen
            [2] Alle Passwörter anzeigen
            [3] Exit
            """)
        let choice = readLine()!
        switch choice {
        case "1":
            let item = createNewItem()
            addItem(item)
        case "2":
            print("Bitte gib das Masterpasswort ein:")
            let masterPassword = readLine()!
            printAllItems(password: masterPassword)
        case "3":
            print("Bye!")
            exit (0)
        default:
            menu()
        }
    }
    
    //Aufgabe 2.3 in Methode einbauen.
    func searchAllNames(name: String) {
        for item in items {
            if nameGleich(item, name) {
                print("Nutzername: \(name) in Item Nr. \(item.id) gefunden!")
            } else {
                print ("Nicht \(name), sondern \(item.userName) gefunden!")
            }
        }
    }
    
    //Aufgabe 3.1 Tresor Items sortieren.
    func sortAllItems() {
        items.sort(by: { $0.website < $1.website })
    }
    
    //Aufgabe 3.2 Tresor Items filtern.
    func filterForWebsite(site: String) -> [TresorItem] {
        items.filter { $0.website.contains (site)}
    }
    
    //Aufgabe 3.3 Print and Sort
    func filterAndSort() {
        items.sorted(by: { $0.website < $1.website }).forEach { print($0.website) }
    }
}
