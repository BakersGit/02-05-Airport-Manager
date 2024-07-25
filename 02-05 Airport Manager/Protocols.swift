//  Protocols.swift
//  02-05 Airport Manager
//  Created by Kai Becker on 25.07.24.
import Foundation
// 4.1 Vorgaben für das Abheben & Landen
// 4.1.1
protocol departed {
    var departed: Bool {get set}
    func startSequence ()
    func landingSequence ()}

protocol Transportation {
    var passengerName: String {get}
    var arrivalTime: String {get}
    func arrival ()
}
