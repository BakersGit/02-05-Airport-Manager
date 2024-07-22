//
//  Class & Struct.swift
//  02-05 Airport Manager
//
//  Created by Kai Becker on 22.07.24.
//

import Foundation

// ----- 1.2 Flugzeug modellieren -----
// 1.2.1

class airplane {
    var model : String
    var passengers: Int = 0
    
    init(model: String) {
        self.model = model
    }
    func passengerCount () {
        print("""
Plane Model: \(model) 🛩️
Passengers: \(passengers) 👫
------------------------
""")
    }
}
