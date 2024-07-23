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
    var gate: String?
    
    
    init(model: String, gate: String) {
        self.model = model
        self.gate = gate
    }
    func passengerCount () {
        print("""
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
🛬 Gate: \(gate ?? "Already took off 🛫")
------------------------
""")
    }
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
    
    init(model: String, gate: String, amountOfPropellers: Int) {
        self.amountOfPropellers = amountOfPropellers
        super.init(model: model, gate: gate)}
    override func passengerCount () {
        print("""
Type of Plane: Propeller-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
🛬 Gate: \(gate ?? "Already took off 🛫")
💠 Propellers: \(amountOfPropellers)
------------------------
""")
    }
}
// 2.1.2 + 2.2
class JetPlane: Airplane{
    var machLevel: Int
    
    init(model: String, gate: String, machLevel:  Int) {
        self.machLevel = machLevel
        super.init(model: model, gate: gate)
    }
    override func passengerCount () {
        print("""
Type of Plane: Jet-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
🛬 Gate: \(gate ?? "Already took off 🛫")
⚡️ Mach Power/Speed: Mach: \(machLevel)
------------------------
""")
    }
}
