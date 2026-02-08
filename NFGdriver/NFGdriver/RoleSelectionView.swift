import SwiftUI

struct RoleSelectionView: View {
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var firebaseService = FirebaseService.shared
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Logo
                Image("nfg-logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200)
                    .padding(.top, 60)
                    .padding(.bottom, 40)
                
                // Role selection buttons
                VStack(spacing: 24) {
                    Text("Select Your Role")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.nfgBlue)
                        .padding(.bottom, 32)
                    
                    // Driver Button
                    NavigationLink(destination: DriverSignInView()) {
                        HStack {
                            Image(systemName: "car.fill")
                                .font(.system(size: 20))
                            Text("Driver")
                                .font(.system(size: 17, weight: .bold))
                        }
                    }
                    .primaryButtonStyle()
                    
                    // Admin Button
                    NavigationLink(destination: AdminSignInView()) {
                        HStack {
                            Image(systemName: "person.badge.key.fill")
                                .font(.system(size: 20))
                            Text("Admin")
                                .font(.system(size: 17, weight: .bold))
                        }
                    }
                    .primaryButtonStyle()
                }
                .padding(.horizontal, 24)
                
                Spacer()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarHidden(true)
    }
} 