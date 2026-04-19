//
//  AuthViewModel.swift
//  AuthDemo
//
//  Created by Britt.Reid on 2026-04-19.
//

import Foundation
import FirebaseAuth
import Combine

class AuthViewModel: ObservableObject {
    @Published var isUserLoggedIn = false
    @Published var errorMessage = ""

    init() {
        // Check if a user is already signed in
        self.isUserLoggedIn = Auth.auth().currentUser != nil
    }

    func signUp(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
                return
            }
            self.isUserLoggedIn = true
        }
    }

    func login(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                self.errorMessage = error.localizedDescription
                return
            }
            self.isUserLoggedIn = true
        }
    }

    func logout() {
        do {
            try Auth.auth().signOut()
            self.isUserLoggedIn = false
        } catch {
            print("Error signing out")
        }
    }
}
