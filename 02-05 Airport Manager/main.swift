//  main.swift
//  02-05 Airport Manager
//  Created by Fabian Moreno on 22.07.24.
import Foundation

// ----- 1.2 Flugzeug modellieren -----
// 1.2.2
var luxuryJet1 = LuxuryJet(model: "A380", passengers: 0, gate: "Gate 1", serviceOnboard: "Full", machLevel: 2, suitsOnboard: 6, passengersMaximum: 50, crewmembers: 4, departed: true)
var basicJet1 = CommercialJet(model: "B747", passengers: 0, gate: "Gate 2", serviceOnboard: "Basic", machLevel: 2, passengersMaximum: 350, crewmembers: 6, departed: false)
var JumbooJet1 = JumobJet(model: "A321", passengers: 0, gate: "", serviceOnboard: "Standard", machLevel: 1, passengersMaximum: 1000, crewmembers: 12, departed: true)
var propellerPlane1 = PropellerPlane(model: "Antonov-22", passengers: 0, gate: "Gate 3", amountOfPropellers: 4, passengersMaximum: 120, crewmembers: 2, departed: true)
var propellerPlane2 = waterPlane(model: "Air-13", passengers: 0, gate: "Gate 4", ableToLandOnWater: true, amountOfPropellers: 2, passengersMaximum: 10, crewmembers: 4, departed: false)
var jetPlane1 = CommercialJet(model: "SI-89", passengers: 0, gate: "5", serviceOnboard: "Full", machLevel: 3, passengersMaximum: 300, crewmembers: 6, departed: false)
var jetPlane2 = CommercialJet(model: "PX-3", passengers: 0, gate: "6", serviceOnboard: "Basic", machLevel: 3, passengersMaximum: 250, crewmembers: 6, departed: false)
var paperCraft1 = PaperAirplane(model: "Din-A4", passengers: 0, gate: "", amountOfPropellers: 0, passengersMaximum: 0, crewmembers: 0, departed: false)
var cargoPlane1 = CargoPlane(model: "Sixe-16", passengers: 0, gate: "4", ableToLandOnWater: true, amountOfPropellers: 4, passengersMaximum: 50, crewmembers: 2, departed: true)

// ----- 1.3 Flughafen Array -----
// 1.3.1
let frankfurtAirport: [Airplane] = [luxuryJet1, basicJet1, JumbooJet1, propellerPlane1, propellerPlane2, jetPlane1, jetPlane2, cargoPlane1, paperCraft1]

// 1.3.2
for airplane in frankfurtAirport {
    airplane.airplaneDetails()
}

// ----- 1.4 Boarding -----
// 1.4.1
print("""

*********💺Boarding💺*********

""")
luxuryJet1.passengers = 60

luxuryJet1.airplaneDetails()

//1.4.2// 1.4.3
for airplane in frankfurtAirport {
    airplane.airplaneDetails()
}

// Der Struct ist ein Wertetyp, welcher in das Array hinein kopiert wird. Folglich sind die Daten direkt in den Instanzen enthalten. Daher können wir so nicht direkt auf diese Daten zugreifen. Hierfür müsste man den Referenztyp "Class" nutzen um so direkt darauf zugreifen zu können. Der Referenztyp weist im vergleich zum Wertetyp direkt auf die tatsächlichen Daten. Er erhält daher keine Daten, sondern greift auf die Speicheradresse direkt zu.

let passenger1: Passenger = Passenger(passengerName: "Felix Flieger", bookedAirplane: frankfurtAirport[2])
let passenger2: Passenger = Passenger(passengerName: "Max Muster", bookedAirplane: frankfurtAirport[1])
let passenger3: Passenger = Passenger(passengerName: "Markus Mörder", bookedAirplane: frankfurtAirport[0])
let passenger4: Passenger = Passenger(passengerName: "Paul Protz", bookedAirplane: luxuryJet1)

passenger1.boardingPass()
passenger4.boardingPass()

luxuryJet1.airplaneDetails()
luxuryJet1.totalPassengers = luxuryJet1.crewmembers + luxuryJet1.passengers

luxuryJet1.landingSequence()
luxuryJet1.startSequence()
luxuryJet1.startSequence()

var taxi1 = Taxi(taxiNumber: 1111, passengerName: "Igor", arrivalTime: "18:00")
var train1 = Train(trainModel: "ICE", passengerName: "Mark", arrivalTime: "14:23")

func departureTaxi (Taxi:Taxi) {
    print("""
-----Passager arrived!-----
Passenger:\(Taxi.passengerName)
Taxi: \(Taxi.taxiNumber)
""")
}

train1.arrival()
taxi1.arrival()
