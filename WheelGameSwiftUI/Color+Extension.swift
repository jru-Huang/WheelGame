
//
//  Color+Extension.swift
//  WheelGameSwiftUI
//
//  Created by 7943 on 2025/10/2.
//

import SwiftUI

extension Color {
    init(r: Double, g: Double, b: Double) {
        self.init(red: r / 255.0, green: g / 255.0, blue: b / 255.0)
    }
}
