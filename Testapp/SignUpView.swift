import SwiftUI

struct SignUpView: View {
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

#Preview {
    SignUpView(onSignUp: {}, onBackToSignIn: {})
}
