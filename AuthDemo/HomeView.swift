//
//  HomeView.swift
//  AuthDemo
//
//  Created by Britt.Reid on 2026-04-19.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var viewModel: AuthViewModel

    var body: some View {
        NavigationView {
            VStack {
                Text("You are logged in!")
                    .font(.headline)
                
                Button("Logout") {
                    viewModel.logout()
                }
                .foregroundColor(.red)
                .padding()
            }
            .navigationTitle("Home")
        }
    }
}
