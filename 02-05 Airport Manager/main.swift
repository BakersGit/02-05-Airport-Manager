//  main.swift
//  02-05 Airport Manager
//  Created by Fabian Moreno on 22.07.24.

import Foundation

// ----- 1.2 Flugzeug modellieren -----
// 1.2.2
var airplane1 = Airplane(model: "A380", gate: "Gate 1")
var airplane2 = Airplane(model: "B747", gate: "Gate 2")
var airplane3 = Airplane(model: "A321", gate: "")
var airplane4 = Airplane(model: "A522", gate: "")
var propellerPlane1 = PropellerPlane(model: "Antonov-22", gate: "Gate 3", amountOfPropellers: 4)
var propellerPlane2 = PropellerPlane(model: "Air-13", gate: "Gate 4", amountOfPropellers: 1)
var jetPlane1 = JetPlane(model: "SI-89", gate: "5", machLevel: 3)
var jetPlane2 = JetPlane(model: "PX-3", gate: "6", machLevel: 3)

// ----- 1.3 Flughafen Array -----
// 1.3.1
let frankfurtAirport: [Airplane] = [airplane1, airplane2, airplane3, airplane4, propellerPlane1, propellerPlane2, jetPlane1, jetPlane2]

/* Alternative
 let frankfurt1: [PropellerPlane] = [propellerPlane1, propellerPlane2]
let frankfurt2: [JetPlane] = [jetPlane1, jetPlane2]
let frankfurtAllPlanes: [Any] = frankfurt + frankfurt1 + frankfurt2
 */
// 1.3.2
for airplane in frankfurtAirport {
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
for airplane in frankfurtAirport {
    airplane.passengerCount()
}

// Der Struct ist ein Wertetyp, welcher in das Array hinein kopiert wird. Folglich sind die Daten direkt in den Instanzen enthalten. Daher können wir so nicht direkt auf diese Daten zugreifen. Hierfür müsste man den Referenztyp "Class" nutzen um so direkt darauf zugreifen zu können. Der Referenztyp weist im vergleich zum Wertetyp direkt auf die tatsächlichen Daten. Er erhält daher keine Daten, sondern greift auf die Speicheradresse direkt zu.


let passenger1: Passenger = Passenger(passengerName: "Felix Flieger", bookedAirplane: frankfurtAirport[2])
let passenger2: Passenger = Passenger(passengerName: "Max Muster", bookedAirplane: frankfurtAirport[1])
let passenger3: Passenger = Passenger(passengerName: "Lisa Liebhaber", bookedAirplane: frankfurtAirport[3])
let passenger4: Passenger = Passenger(passengerName: "Markus Mörder", bookedAirplane: frankfurtAirport[0])
let passenger5: Passenger = Passenger(passengerName: "Paul Protz", bookedAirplane: airplane1)

passenger1.boardingPass()
passenger5.boardingPass()
