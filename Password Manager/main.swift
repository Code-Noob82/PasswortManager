import Foundation

print("Hello, World!")

//Aufgabe 1.2
print()

print ("-------------------------------Aufgabe 1.2-------------------------------------")

let item1 = TresorItem(website: "example.com", userName: "benutzer1", pw: "geheimesPasswort")
let item2 = TresorItem(website: "google.com", userName: "benutzer2", pw: "nochEinPasswort")

print(item1) // Ausgabe: ID: 1, Website: example.com, Benutzername: benutzer1, Passwort: geheimesPasswort
print(item2) // Ausgabe: ID: 2, Website: google.com, Benutzername: benutzer2, Passwort: nochEinPasswort

var items: [TresorItem] = []
items.append(item1)
items.append(item2)

for item in items{
    print(item)
}
print()

print ("-------------------------------Aufgabe 1.3-------------------------------------")
let meinTresor = Tresor(masterPassword: "supergeheim")
//let item3 = TresorItem(website: "google.com", userName: "max", pw: "password123")
//let item4 = TresorItem(website: "apple.com", userName: "benutzer1", pw: "geheimesPasswort")
//let item5 = TresorItem(website: "amazon.de", userName: "maria", pw: "nochEinPasswort")
//let item6 = TresorItem(website: "facebook.com", userName: "user1", pw: "password2345")
//
//meinTresor.addItem(item3)
//meinTresor.addItem(item4)
//meinTresor.addItem(item5)
//meinTresor.addItem(item6)
//meinTresor.printAllItems(password: "supergeheim")
//print()
//print ("-------------------------------Aufgabe 1.4-------------------------------------")
//print(meinTresor.createNewItem())
//print()
//print ("-------------------------------Aufgabe 1.5-------------------------------------")
//meinTresor.menu()
//print()
//print ("-------------------------------Aufgabe 1.6-------------------------------------")
//print()
//print ("-------------------------------Aufgabe 2.1-------------------------------------")
//druckeBeschreibung()
//druckeSpeicherInfo()
//print()
//let item7 = TresorItem(website: "disney.com", userName: "Schnuffi", pw: "Hallo2025")
//meinTresor.addItem(item7)
//item7.fuehreAus(aktion: druckeBeschreibung)
//print()
//print ("-------------------------------Aufgabe 2.2-------------------------------------")
//passwordLaenge("123456")
//print()
//print ("-------------------------------Aufgabe 2.3-------------------------------------")
//print (nameGleich(item7, "Puffi"))
//print()
//print (nameGleich(item7, "Schnuffi"))
//print()
//meinTresor.searchAllNames(name: "Max")
//print()
//print ("-------------------------------Aufgabe 3.1-------------------------------------")
//print()
//let item8 = TresorItem(website: "bing.com", userName: "fritz", pw: "pw5")
//let item9 = TresorItem(website: "ebay.com", userName: "susi", pw: "pw4")
//meinTresor.addItem(item8)
//meinTresor.addItem(item9)
//meinTresor.sortAllItems()
//print()
//print ("-------------------------------Aufgabe 4.1-------------------------------------")
print()
//let tresorButton = Button(title: "Eintag hinzufügen", action: {meinTresor.menu()})
//tresorButton.click()
//print()
//print ("-------------------------------Aufgabe 4.2-------------------------------------")
print()
print ("-------------------------------Aufgabe 4.2-------------------------------------")
let tresorButton1 = Button(title: "Dies ist eine neue Aktion", action: {meinTresor.menu()})
tresorButton1.click()
print()

