import Foundation

print("Hello, World!")

//Aufgabe 1.2
print()

print ("-------------------------------Aufgabe 1.2-------------------------------------")

let item1 = TresorItem(id: UUID(), website: "example.com", userName: "benutzer1", pw: "geheimesPasswort")
let item2 = TresorItem(id: UUID(), website: "google.com", userName: "benutzer2", pw: "nochEinPasswort")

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
let item3 = TresorItem(id: UUID(), website: "google.com", userName: "max", pw: "password123")
let item4 = TresorItem(id: UUID(), website: "apple.com", userName: "benutzer1", pw: "geheimesPasswort")
let item5 = TresorItem(id: UUID(), website: "amazon.de", userName: "maria", pw: "nochEinPasswort")
let item6 = TresorItem(id: UUID(), website: "facebook.com", userName: "user1", pw: "password2345")

meinTresor.addItem(item3)
meinTresor.addItem(item4)
meinTresor.addItem(item5)
meinTresor.addItem(item6)
meinTresor.printAllItems(password: "supergeheim")
print()
print ("-------------------------------Aufgabe 1.4-------------------------------------")
print(meinTresor.createNewItem())
print()
print ("-------------------------------Aufgabe 1.5-------------------------------------")
meinTresor.menu()
print()
print ("-------------------------------Aufgabe 1.6-------------------------------------")
