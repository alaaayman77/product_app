//
//  Employee.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 30/04/2026.
//

import Foundation
class Employee  : Person{
    override func getSalary() -> Double {
        return salary * 10
    }
}
