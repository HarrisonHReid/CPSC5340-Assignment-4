//
//  AuthView.swift
//  AuthDemo
//
//  Created by Britt.Reid on 2026-04-19.
//

import SwiftUI

struct AuthView: View {
    @State private var email = ""
    @State private var password = ""
    @EnvironmentObject var viewModel: AuthViewModel

    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome")
                .font(.largeTitle).bold()
            
            TextField("Email", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .autocapitalization(.none)
            
            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            if !viewModel.errorMessage.isEmpty {
                Text(viewModel.errorMessage)
                    .foregroundColor(.red).font(.caption)
            }

            Button("Login") {
                viewModel.login(email: email, password: password)
            }
            .buttonStyle(.borderedProminent)

            Button("Create Account") {
                viewModel.signUp(email: email, password: password)
            }
        }
        .padding()
    }
}
