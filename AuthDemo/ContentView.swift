//
//  ContentView.swift
//  AuthDemo
//
//  Created by Britt.Reid on 2026-04-19.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = AuthViewModel()

    var body: some View {
        Group {
            if viewModel.isUserLoggedIn {
                HomeView()
            } else {
                AuthView()
            }
        }
        .environmentObject(viewModel)
    }
}
