//
//  ContentView.swift
//  UserValidationProject
//
//  Created by Praveen V on 17/06/26.
//

import SwiftUI

struct SignUpView: View {
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var age: Int = 18

    var isNameValid: Bool {
        fullName.trimmingCharacters(in: .whitespaces).count >= 2
    }

    var isEmailValid: Bool {
        email.contains("@") && email.contains(".") && !email.contains(" ")
    }

    var isPasswordValid: Bool {
        password.count >= 6
    }

    var doPasswordsMatch: Bool {
        !confirmPassword.isEmpty && password == confirmPassword
    }

    var isAgeValid: Bool {
        age >= 13
    }

    var isFormValid: Bool {
        isNameValid && isEmailValid && isPasswordValid && doPasswordsMatch && isAgeValid
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Create Account")
                    .font(.largeTitle)
                    .bold()

                VStack(alignment: .leading, spacing: 4) {
                    TextField("Full Name", text: $fullName)
                        .textFieldStyle(.roundedBorder)

                    if !fullName.isEmpty && !isNameValid {
                        Text("Name must be at least 2 characters")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }

                VStack(alignment: .leading, spacing: 4) {
                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)

                    if !email.isEmpty && !isEmailValid {
                        Text("Enter a valid email address")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }

                VStack(alignment: .leading, spacing: 4) {
                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)

                    if !password.isEmpty && !isPasswordValid {
                        Text("Password must be at least 6 characters")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }

                VStack(alignment: .leading, spacing: 4) {
                    SecureField("Confirm Password", text: $confirmPassword)
                        .textFieldStyle(.roundedBorder)

                    if !confirmPassword.isEmpty && !doPasswordsMatch {
                        Text("Passwords do not match")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }

                AgeStepperView(age: $age)

                if !isAgeValid {
                    Text("You must be at least 13 years old")
                        .font(.caption)
                        .foregroundColor(.red)
                }

                Button("Sign Up") {
                    print("Signed up: \(fullName), \(email), age \(age)")
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
                .disabled(!isFormValid)
            }
            .padding()
        }
    }
}

struct AgeStepperView: View {
    @Binding var age: Int
    let minAge = 13
    let maxAge = 100

    var body: some View {
        HStack {
            Text("Age: \(age)")
            Spacer()
            Button {
                if age > minAge { age -= 1 }
            } label: {
                Image(systemName: "minus.circle.fill")
                    .font(.title2)
            }
            .disabled(age <= minAge)

            Button {
                if age < maxAge { age += 1 }
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
            }
            .disabled(age >= maxAge)
        }
        .padding(10)
        .overlay(
            RoundedRectangle(cornerRadius: 5)
                .stroke(Color.gray.opacity(0.4))
        )
    }
}

#Preview {
    SignUpView()
}

