//  Extensions.swift
//  02-05 Airport Manager
//  Created by Kai Becker on 24.07.24.
import Foundation

extension Airplane {
    func ready() {
    print("""
############### ATTENTION! ###################
The Flight '\(model)' is ready to take off!
############### ATTENTION! ###################
""")
    }
}

// --------------------

extension String {
    func tab() -> String {
        return "   " + self
    }
}

// --------------------
