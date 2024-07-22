//  main.swift
//  02-05 Airport Manager
//  Created by Fabian Moreno on 22.07.24.

import Foundation

// ----- 1.2 Flugzeug modellieren -----
// 1.2.2
var airplane1 = airplane(model: "A380")
var airplane2 = airplane(model: "B747")
var airplane3 = airplane(model: "A321")
var airplane4 = airplane(model: "A522")

// ----- 1.3 Flughafen Array -----
// 1.3.1
let frankfurt: [airplane] = [airplane1, airplane2, airplane3, airplane4]

// 1.3.2
for airplane in frankfurt {
    airplane.passengerCount()
}

// ----- 1.4 Boarding -----
// 1.4.1
print("""

*********💺Boarding💺*********

""")
airplane1.passengers = 100
airplane2.passengers = 250
airplane3.passengers = 300
airplane4.passengers = 500
airplane1.passengerCount()
airplane2.passengerCount()
airplane3.passengerCount()
airplane4.passengerCount()

//1.4.2// 1.4.3
for airplane in frankfurt {
    airplane.passengerCount()
}

// Der Struct ist ein Wertetyp, welcher in das Array hinein kopiert wird. Folglich sind die Daten direkt in den Instanzen enthalten. Daher können wir so nicht direkt auf diese Daten zugreifen. Hierfür müsste man den Referenztyp "Class" nutzen um so direkt darauf zugreifen zu können. Der Referenztyp weist im vergleich zum Wertetyp direkt auf die tatsächlichen Daten. Er erhält daher keine Daten, sondern greift auf die Speicheradresse direkt zu.
