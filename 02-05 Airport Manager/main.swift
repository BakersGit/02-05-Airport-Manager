//  main.swift
//  02-05 Airport Manager
//  Created by Fabian Moreno on 22.07.24.

import Foundation

var airplane1 = airplane(model: "A380")
var airplane2 = airplane(model: "B747")
var airplane3 = airplane(model: "A321")
var airplane4 = airplane(model: "A522")


let frankfurt: [airplane] = [airplane1, airplane2, airplane3, airplane4]


for airplane in frankfurt {
    airplane.passengerCount()
}

print("""

--------Boarding--------

""")

airplane1.passengers = 100
airplane2.passengers = 250
airplane3.passengers = 300
airplane4.passengers = 500

airplane1.passengerCount()
airplane2.passengerCount()
airplane3.passengerCount()
airplane4.passengerCount()

for airplane in frankfurt {
    airplane.passengerCount()
    }

// Struct ist ein Wertetyp der in das Array hinein kopiert wird. Daher werden Änderungen nicht an der Kopie vorgenommen. Hierfür müsste man einen Referenztypen nutzen.
