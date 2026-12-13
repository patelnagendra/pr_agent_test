import SwiftUI

struct HomeView: View {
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

struct HomeCard: View {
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
    HomeView(onSignOut: {})
}
