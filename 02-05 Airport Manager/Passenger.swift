//  Passenger.swift
//  02-05 Airport Manager
//  Created by Kai Becker on 24.07.24.
import Foundation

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
