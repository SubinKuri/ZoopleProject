//
//  DemoApp.swift
//  Demo
//
//  Created by subin kurian on 24/10/25.
//

import SwiftUI

@main
struct DemoApp: App {
    @AppStorage("hasSeenIntro", store: UserDefaults.standard) private var hasSeenIntro: Bool = false
    var body: some Scene {
        WindowGroup {
            
            if hasSeenIntro {
                ContentView()
                    .onAppear {
                                  print("hasSeenIntro:", hasSeenIntro)
                              }
            }
            else{
                IntroView()
            }
        }
    }
}
