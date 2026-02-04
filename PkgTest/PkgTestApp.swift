//
//  PkgTestApp.swift
//  PkgTest
//
//  Created by kse2 on 04.02.2026.
//

import SwiftUI
import MacrosForSwift

@main
struct PkgTestApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}



private let fooVar = #toString(PkgTestApp.self)
