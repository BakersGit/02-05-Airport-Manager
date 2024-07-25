
//  Transportation.swift
//  02-05 Airport Manager

//  Created by Kai Becker on 25.07.24.

import Foundation

struct Taxi: Transportation {
    var arrivalTime: String
    var taxiNumber: Int
    var passengerName: String
    
    init(taxiNumber: Int, passengerName: String, arrivalTime: String) {
        self.taxiNumber = taxiNumber
        self.passengerName = passengerName
        self.arrivalTime = arrivalTime
    }
    
    func arrival() {
        print("""
---🚕-Taxi-🚕---
Passenger: \(passengerName)
Taxi-Number: \(taxiNumber)
Arrival: \(arrivalTime)
""")
    }
    
}
struct Train: Transportation {
    var arrivalTime: String
    var trainModel: String
    var passengerName: String
    
    func arrival() {
        print("""
---🚅-Train-🚅---
Passenger: \(passengerName)
Train-Model: \(trainModel)
Arrival: \(arrivalTime)
""")
    }
    
    init(trainModel: String, passengerName: String, arrivalTime: String) {
        self.trainModel = trainModel
        self.passengerName = passengerName
        self.arrivalTime = arrivalTime
    }
}

