//
//  LoginView.swift
//  Fourth
//
//  Created by user@5 on 03/04/26.
//

import SwiftUI

struct LoginView: View {
    @Binding var isLoggedIn: Bool
    @State private var email = ""
    @State private var password = ""
    
    let sageGreen = Color(red: 0.55, green: 0.75, blue: 0.65)
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Text("Welcome Back")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Sign in to continue your recovery journey.")
                .foregroundColor(.secondary)
            
            VStack(spacing: 15) {
                TextField("Email Address", text: $email)
                    .padding()
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(12)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                
                SecureField("Password", text: $password)
                    .padding()
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(12)
            }
            .padding(.horizontal, 30)
            
            Button(action: {
                // TODO: Wire this up to Supabase Auth!
                // For the demo, we just bypass it by setting isLoggedIn to true
                isLoggedIn = true
            }) {
                Text("Sign In")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(sageGreen)
                    .cornerRadius(15)
                    .padding(.horizontal, 30)
            }
            
            Button(action: {
                // Action for sign up
            }) {
                Text("Don't have an account? Sign Up")
                    .font(.subheadline)
                    .foregroundColor(sageGreen)
            }
            
            Spacer()
        }
    }
}
