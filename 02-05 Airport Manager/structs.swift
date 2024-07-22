//
//  structs.swift
//  02-05 Airport Manager
//
//  Created by Kai Becker on 22.07.24.
//

import Foundation

struct airplane {
    var model : String
    var passengers: Int = 0
    
    init(model: String) {
           self.model = model
       }
    func passengerCount () {
        print("""
Plane Model: \(model)
Passengers: \(passengers)
------------------------
""")
    }
}
