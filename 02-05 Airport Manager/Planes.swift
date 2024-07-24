//
//  Planes.swift
//  02-05 Airport Manager
//
//  Created by Kai Becker on 24.07.24.
//

import Foundation
//------------------------------------------ 1.PrimaryClass AirPlane -----------------------------------------
class Airplane {
    var model : String
    var passengers: Int = 0
    var passengersMaximum: Int
    var crewmembers: Int
    var gate: String?
    
    
    init(model: String, passengers: Int, gate: String, passengersMaximum: Int, crewmembers: Int){
        self.model = model
        self.passengers = passengers
        self.gate = gate
        self.passengersMaximum = passengersMaximum
        self.crewmembers = crewmembers
        
    }
    func airplaneDetails () {
        print("""
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
--------------------------------
""")
    }
    
    var freeSeats: Int {
        get{
            return self.passengersMaximum - self.passengers
        }
    }
    
    var totalPassengers: Int {
        get{
            return self.crewmembers + self.passengers
        } set {
            if totalPassengers <= self.passengersMaximum{
                self.passengers = newValue - self.crewmembers
            } else {
                print("❗️The Maximum Capacity of Passengers has been exceeded❗️")
            }
        }
    }
}
//------------------------------------------ 2.SecondaryClass PropellerPlane -----------------------------------------
// ----- 2.1 Weitere Flugzeugtypen -----
// 2.1.1 + 2.2
class PropellerPlane: Airplane{
    var amountOfPropellers: Int
    
    init(model: String, passengers: Int, gate: String, amountOfPropellers: Int, passengersMaximum: Int, crewmembers: Int) {
        self.amountOfPropellers = amountOfPropellers
        super.init(model: model, passengers: passengers, gate: gate, passengersMaximum: passengersMaximum, crewmembers: crewmembers)}
    override func airplaneDetails () {
        print("""
Type of Plane: Propeller-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
💠 Propellers: \(amountOfPropellers)
-----------------------------
""".tab())
    }
}
//------------------------------------------ 2.SecondaryClass JetPlane -----------------------------------------

// 2.1.2 + 2.2
class JetPlane: Airplane{
    var machLevel: Int
    
    init(model: String, passengers: Int, gate: String, machLevel:  Int, passengersMaximum: Int, crewmembers: Int) {
        self.machLevel = machLevel
        super.init(model: model,passengers: passengers, gate: gate, passengersMaximum: passengersMaximum,crewmembers: crewmembers)
    }
    override func airplaneDetails () {
        print("""
Type of Plane: Jet-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
⚡️ Mach Power/Speed: Mach: \(machLevel)
------------------------------
""".tab())
    }
}
// ----- 2.3 Noch mehr Flugzeugtypen -----
//------------------------------------- 3.TertiaryClass JetPlane - Jumbo -----------------------------------------

class JumobJet: JetPlane{
    var serviceOnboard: String
    
    init(model: String, passengers: Int, gate: String, serviceOnboard: String, machLevel:  Int, passengersMaximum: Int, crewmembers: Int) {
        self.serviceOnboard = serviceOnboard
        super.init(model: model, passengers: passengers, gate: gate, machLevel: machLevel, passengersMaximum: passengersMaximum, crewmembers: crewmembers)
    }
    final override func airplaneDetails () {
        print("""
Type of Plane: Jumbo-Jet
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
🍽️ Service: \(serviceOnboard)
⚡️ Mach Power/Speed: Mach: \(machLevel)
------------------------------
""".tab())
    }
}
//------------------------------------- 3.TertiaryClass JetPlane - Luxury -----------------------------------------

class LuxuryJet: JetPlane{
    var serviceOnboard: String
    var suitsOnboard: Int
    
    init(model: String, passengers: Int, gate: String, serviceOnboard: String, machLevel:  Int, suitsOnboard: Int, passengersMaximum: Int, crewmembers: Int) {
        self.serviceOnboard = serviceOnboard
        self.suitsOnboard = suitsOnboard
        super.init(model: model, passengers: passengers, gate: gate, machLevel: machLevel, passengersMaximum: passengersMaximum, crewmembers: crewmembers)
    }
    final override func airplaneDetails () {
        print("""
Type of Plane: Luxury-Jet
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
🍽️ Service: \(serviceOnboard)
🛌 Suits: \(suitsOnboard)
⚡️ Mach Power/Speed: Mach: \(machLevel)
------------------------------
""".tab())
    }
}
//------------------------------------- 3.TertiaryClass JetPlane - CommercialJet -----------------------------------------

class CommercialJet: JetPlane{
    var serviceOnboard: String
    var suitsOnBoard: Bool = false
    
    init(model: String, passengers: Int, gate: String, serviceOnboard: String, machLevel:  Int, passengersMaximum: Int, crewmembers: Int) {
        self.serviceOnboard = serviceOnboard
        super.init(model: model, passengers: passengers, gate: gate, machLevel: machLevel, passengersMaximum: passengersMaximum, crewmembers: crewmembers)
    }
    final override func airplaneDetails () {
        print("""
Type of Plane: Commercial-Jet
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
🍽️ Service: \(serviceOnboard)
🛌 Suits: \(suitsOnBoard)
⚡️ Mach Power/Speed: Mach: \(machLevel)
------------------------------
""".tab())
    }
}
//------------------------------------- 3.TertiaryClass PropellerPlane - WaterPlane -----------------------------------------

class waterPlane: PropellerPlane{
    var ableToLandOnWater: Bool
    
    init(model: String, passengers: Int, gate: String, ableToLandOnWater: Bool, amountOfPropellers: Int, passengersMaximum: Int, crewmembers: Int) {
        self.ableToLandOnWater = ableToLandOnWater
        super.init(model: model, passengers: passengers, gate: gate, amountOfPropellers: amountOfPropellers, passengersMaximum: passengersMaximum, crewmembers: crewmembers)}
    override func airplaneDetails () {
        print("""
Type of Plane: Water-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
💠 Propellers: \(amountOfPropellers)
🌊 Can land on Water: \(ableToLandOnWater)
-----------------------------
""".tab())
    }
}
//------------------------------------- 3.TertiaryClass PropellerPlane - CargoPlane -----------------------------------------

class CargoPlane: PropellerPlane{
    var ableToLandOnWater: Bool
    
    init(model: String, passengers: Int, gate: String, ableToLandOnWater: Bool, amountOfPropellers: Int, passengersMaximum: Int,  crewmembers: Int) {
        self.ableToLandOnWater = ableToLandOnWater
        super.init(model: model, passengers: passengers, gate: gate, amountOfPropellers: amountOfPropellers, passengersMaximum: passengersMaximum, crewmembers: crewmembers)}
    override func airplaneDetails () {
        print("""
Type of Plane: Cargo-Plane
🛩️ Plane Model: \(model.capitalized)
👤 Passengers: \(passengers)
💺 Maximum Seats: \(passengersMaximum)
💺 Free Seats: \(freeSeats)
🛬 Gate: \(gate ?? "Already took off 🛫")
💠 Propellers: \(amountOfPropellers)
🌊 Can land on Water: \(ableToLandOnWater)
-----------------------------
""".tab())
    }
}
//------------------------------------ 3.TertiaryClass PaperCraft - PaperPlane ----------------------------------------

// Joke
class PaperAirplane: Airplane {
    var amountOfPropellers: Int
    
    init(model: String, passengers: Int, gate: String, amountOfPropellers: Int, passengersMaximum: Int,  crewmembers: Int) {
        self.amountOfPropellers = amountOfPropellers
        super.init(model: model, passengers: passengers, gate: gate, passengersMaximum: passengersMaximum, crewmembers: crewmembers)}
    override func airplaneDetails () {
        print("""
Type of Plane: Paper-Plane
🛩️ Plane Model: \(model)
-----------------------------
""".tab())
    }
}
