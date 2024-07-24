//
//  Class & Struct.swift
//  02-05 Airport Manager
//
//  Created by Kai Becker on 22.07.24.
//

import Foundation

// ----- 1.2 Flugzeug modellieren -----
// 1.2.1

class Airplane {
    var model : String
    var passengers: Int = 0
    var passengersMaximum: Int
    var gate: String?
    
    
    init(model: String, gate: String, passengersMaximum: Int) {
        self.model = model
        self.gate = gate
        self.passengersMaximum = passengersMaximum
    }
    func airplaneDetails () {
        print("""
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
--------------------------------
""")
    }
    var freeSeats: Int {
        get{
            return self.passengersMaximum-self.passengers
        }}
}
//######################################################

struct Passenger {
    var passengerName: String
    var bookedAirplane: Airplane
    
    func boardingPass () {
    print("""
-------💺Boarding Pass💺--------
👤 Name: \(passengerName)
✈️ Flight: \(bookedAirplane.model.capitalized)
🛬 Gate: \(bookedAirplane.gate ?? "Already took off 🛫")
""")
    }
}
// ----- 2.1 Weitere Flugzeugtypen -----
// 2.1.1 + 2.2
class PropellerPlane: Airplane{
    var amountOfPropellers: Int
    
    init(model: String, gate: String, amountOfPropellers: Int, passengersMaximum: Int) {
        self.amountOfPropellers = amountOfPropellers
        super.init(model: model, gate: gate, passengersMaximum: passengersMaximum)}
    override func airplaneDetails () {
        print("""
Type of Plane: Propeller-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
💠 Propellers: \(amountOfPropellers)
-----------------------------
""")
    }
}
// 2.1.2 + 2.2
class JetPlane: Airplane{
    var machLevel: Int
    
    init(model: String, gate: String, machLevel:  Int, passengersMaximum: Int) {
        self.machLevel = machLevel
        super.init(model: model, gate: gate, passengersMaximum: passengersMaximum)
    }
    override func airplaneDetails () {
        print("""
Type of Plane: Jet-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
⚡️ Mach Power/Speed: Mach: \(machLevel)
------------------------------
""")
    }
}
// ----- 2.3 Noch mehr Flugzeugtypen -----

class JumobJet: JetPlane{
    var serviceOnboard: String
    
    init(model: String, gate: String, serviceOnboard: String, machLevel:  Int, passengersMaximum: Int) {
        self.serviceOnboard = serviceOnboard
        super.init(model: model, gate: gate, machLevel: machLevel, passengersMaximum: passengersMaximum)
    }
  final override func airplaneDetails () {
        print("""
Type of Plane: Jumbo-Jet
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
🍽️ Service: \(serviceOnboard)
------------------------------
""")
    }
}

class LuxuryJet: JetPlane{
    var serviceOnboard: String
    var suitsOnboard: Int
    
    init(model: String, gate: String, serviceOnboard: String, machLevel:  Int, suitsOnboard: Int, passengersMaximum: Int) {
        self.serviceOnboard = serviceOnboard
        self.suitsOnboard = suitsOnboard
        super.init(model: model, gate: gate, machLevel: machLevel, passengersMaximum: passengersMaximum)
    }
    final override func airplaneDetails () {
        print("""
Type of Plane: Jumbo-Jet
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
🍽️ Service: \(serviceOnboard)
🛌 Suits: \(suitsOnboard)
------------------------------
""")
    }
}

class waterPlane: PropellerPlane{
    var ableToLandOnWater: Bool
    
    init(model: String, gate: String, ableToLandOnWater: Bool, amountOfPropellers: Int, passengersMaximum: Int) {
        self.ableToLandOnWater = ableToLandOnWater
        super.init(model: model, gate: gate, amountOfPropellers: amountOfPropellers, passengersMaximum: passengersMaximum)}
    override func airplaneDetails () {
        print("""
Type of Plane: Propeller-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
💠 Propellers: \(amountOfPropellers)
🌊 Can land on Water: \(ableToLandOnWater)
-----------------------------
""")
    }
}

// Joke
class PaperAirplane: Airplane {
    var amountOfPropellers: Int
    
    init(model: String, gate: String, amountOfPropellers: Int, passengersMaximum: Int) {
        self.amountOfPropellers = amountOfPropellers
        super.init(model: model, gate: gate, passengersMaximum: passengersMaximum)}
    override func airplaneDetails () {
        print("""
Type of Plane: Paper-Plane
🛩️ Plane Model: \(model)
-----------------------------
""")
    }
}

class CommercialJet: JetPlane{
    var serviceOnboard: String
    var suitsOnBoard: Bool = false
    
    init(model: String, gate: String, serviceOnboard: String, machLevel:  Int, passengersMaximum: Int) {
        self.serviceOnboard = serviceOnboard
        super.init(model: model, gate: gate, machLevel: machLevel, passengersMaximum: passengersMaximum)
    }
  final override func airplaneDetails () {
        print("""
Type of Plane: Commercial-Jet
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
🍽️ Service: \(serviceOnboard)
🛌 Suits: \(suitsOnBoard)
------------------------------
""")
    }
}

class CargoPlane: PropellerPlane{
    var ableToLandOnWater: Bool
    
    init(model: String, gate: String, ableToLandOnWater: Bool, amountOfPropellers: Int, passengersMaximum: Int) {
        self.ableToLandOnWater = ableToLandOnWater
        super.init(model: model, gate: gate, amountOfPropellers: amountOfPropellers, passengersMaximum: passengersMaximum)}
    override func airplaneDetails () {
        print("""
Type of Plane: Propeller-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
🛬 Gate: \(gate ?? "Already took off 🛫")
💠 Propellers: \(amountOfPropellers)
🌊 Can land on Water: \(ableToLandOnWater)
-----------------------------
""")
    }
}
