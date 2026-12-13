//
//  ContentView.swift
//  Testapp
//
//  Created by Nagendra Patel on 30/05/26.
//

import SwiftUI

enum AuthScreen {
    case signIn
    case signUp
}

struct ContentView: View {
    @State private var currentScreen: AuthScreen = .signIn
    @State private var isSignedIn = false

    var body: some View {
        ZStack {
            if isSignedIn {
                LegacyHomeView {
                    isSignedIn = false
                    currentScreen = .signIn
                }
                .transition(.opacity.combined(with: .move(edge: .trailing)))
            } else {
                switch currentScreen {
                case .signIn:
                    LegacySignInView(
                        onSignIn: {
                            withAnimation(.easeInOut) {
                                isSignedIn = true
                            }
                        },
                        onCreateAccount: {
                            withAnimation(.easeInOut) {
                                currentScreen = .signUp
                            }
                        }
                    )
                    .transition(.opacity.combined(with: .move(edge: .leading)))

                case .signUp:
                    LegacySignUpView(
                        onSignUp: {
                            withAnimation(.easeInOut) {
                                isSignedIn = true
                            }
                        },
                        onBackToSignIn: {
                            withAnimation(.easeInOut) {
                                currentScreen = .signIn
                            }
                        }
                    )
                    .transition(.opacity.combined(with: .move(edge: .trailing)))
                }
            }
        }
        .animation(.easeInOut, value: currentScreen)
        .animation(.easeInOut, value: isSignedIn)
    }
}

struct LegacySignInView: View {
    let onSignIn: () -> Void
    let onCreateAccount: () -> Void

    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Spacer(minLength: 24)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Welcome back")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                    Text("Sign in to continue")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 16) {
                    AuthTextField(
                        title: "Email",
                        placeholder: "name@example.com",
                        text: $email,
                        systemImage: "envelope",
                        keyboardType: .emailAddress
                    )
                    .accessibilityIdentifier("signInEmail")

                    AuthSecureField(
                        title: "Password",
                        placeholder: "Enter password",
                        text: $password,
                        showPassword: $showPassword
                    )
                    .accessibilityIdentifier("signInPassword")

                    HStack {
                        Spacer()
                        Button("Forgot password?") {}
                            .font(.subheadline.weight(.semibold))
                    }

                    Button(action: onSignIn) {
                        Text("Sign In")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(Color.accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .accessibilityIdentifier("signInButton")
                }

                HStack {
                    Rectangle().frame(height: 1).foregroundStyle(.quaternary)
                    Text("OR").font(.caption).foregroundStyle(.secondary)
                    Rectangle().frame(height: 1).foregroundStyle(.quaternary)
                }

                HStack(spacing: 12) {
                    SocialButton(title: "Apple", systemImage: "apple.logo") {}
                    SocialButton(title: "Google", systemImage: "globe") {}
                }

                HStack {
                    Spacer()
                    Text("Don't have an account?")
                        .foregroundStyle(.secondary)
                    Button("Create account", action: onCreateAccount)
                        .fontWeight(.semibold)
                    Spacer()
                }
                .font(.subheadline)
                .accessibilityIdentifier("goToSignUp")

                Spacer(minLength: 24)
            }
            .padding(.horizontal, 24)
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct LegacySignUpView: View {
    let onSignUp: () -> Void
    let onBackToSignIn: () -> Void

    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showPassword = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Spacer(minLength: 12)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Create account")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                    Text("Join us today")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 16) {
                    AuthTextField(
                        title: "Full name",
                        placeholder: "Your name",
                        text: $fullName,
                        systemImage: "person"
                    )
                    .accessibilityIdentifier("signUpFullName")

                    AuthTextField(
                        title: "Email",
                        placeholder: "name@example.com",
                        text: $email,
                        systemImage: "envelope",
                        keyboardType: .emailAddress
                    )
                    .accessibilityIdentifier("signUpEmail")

                    AuthSecureField(
                        title: "Password",
                        placeholder: "Create password",
                        text: $password,
                        showPassword: $showPassword
                    )
                    .accessibilityIdentifier("signUpPassword")

                    AuthSecureField(
                        title: "Confirm password",
                        placeholder: "Repeat password",
                        text: $confirmPassword,
                        showPassword: $showPassword
                    )
                    .accessibilityIdentifier("signUpConfirmPassword")

                    Button(action: onSignUp) {
                        Text("Create Account")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(Color.accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .accessibilityIdentifier("signUpButton")
                }

                HStack {
                    Spacer()
                    Text("Already have an account?")
                        .foregroundStyle(.secondary)
                    Button("Sign in", action: onBackToSignIn)
                        .fontWeight(.semibold)
                    Spacer()
                }
                .font(.subheadline)
                .accessibilityIdentifier("goToSignIn")

                Spacer(minLength: 24)
            }
            .padding(.horizontal, 24)
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct LegacyHomeView: View {
    let onSignOut: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Good morning")
                                .foregroundStyle(.secondary)
                            Text("Welcome home")
                                .font(.system(size: 30, weight: .bold, design: .rounded))
                        }
                        Spacer()
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 44))
                            .foregroundStyle(.tint)
                    }

                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.accentColor.gradient)
                        .frame(height: 180)
                        .overlay {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Your overview")
                                    .font(.headline)
                                    .foregroundStyle(.white.opacity(0.85))
                                Text("Everything is looking good")
                                    .font(.title3.weight(.bold))
                                    .foregroundStyle(.white)
                                Spacer()
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(20)
                        }

                    Text("Quick actions")
                        .font(.title3.weight(.bold))

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        HomeCard(title: "Profile", subtitle: "View your details", systemImage: "person")
                        HomeCard(title: "Messages", subtitle: "Check updates", systemImage: "message")
                        HomeCard(title: "Activity", subtitle: "Recent actions", systemImage: "chart.bar")
                        HomeCard(title: "Settings", subtitle: "Manage preferences", systemImage: "gearshape")
                    }

                    Button(role: .destructive, action: onSignOut) {
                        Label("Sign Out", systemImage: "rectangle.portrait.and.arrow.right")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .padding(.top, 8)
                    .accessibilityIdentifier("signOutButton")
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct AuthTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    let systemImage: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.semibold))

            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .foregroundStyle(.secondary)
                TextField(placeholder, text: $text)
                    .textInputAutocapitalization(.never)
                    .keyboardType(keyboardType)
                    .autocorrectionDisabled()
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct AuthSecureField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    @Binding var showPassword: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.semibold))

            HStack(spacing: 12) {
                Image(systemName: "lock")
                    .foregroundStyle(.secondary)

                if showPassword {
                    TextField(placeholder, text: $text)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                } else {
                    SecureField(placeholder, text: $text)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }

                Button {
                    showPassword.toggle()
                } label: {
                    Image(systemName: showPassword ? "eye.slash" : "eye")
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct SocialButton: View {
    let title: String
    let systemImage: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: systemImage)
                Text(title)
            }
            .font(.subheadline.weight(.semibold))
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct LegacyHomeCard: View {
    let title: String
    let subtitle: String
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: systemImage)
                .font(.title2)
                .foregroundStyle(.tint)
            Text(title)
                .font(.headline)
            Text(subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 120)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ContentView()
}
