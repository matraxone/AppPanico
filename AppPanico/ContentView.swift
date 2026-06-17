//
//  ContentView.swift
//  AppPanico
//
//  Created by Mattia Iafrati on 17/06/26.
//

import SwiftUI

/// Entry point view that shows the HomeView inside a NavigationStack.
struct ContentView: View {
    var body: some View {
        NavigationStack {
            HomeView()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
