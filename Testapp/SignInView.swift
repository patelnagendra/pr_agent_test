import SwiftUI

struct SignInView: View {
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

#Preview {
    SignInView(onSignIn: {}, onCreateAccount: {})
}
