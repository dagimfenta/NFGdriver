import SwiftUI
import FirebaseAuth

struct ContentView: View {
    @StateObject private var firebaseService = FirebaseService.shared
    @State private var showingRoleSelection = true
    
    var body: some View {
        Group {
            if showingRoleSelection {
                RoleSelectionView()
            } else if firebaseService.isAuthenticated {
                if let user = firebaseService.currentUser {
                    // Check if user is admin
                    Task {
                        let db = Firestore.firestore()
                        let adminDoc = try? await db.collection("admins").document(user.uid).getDocument()
                        if adminDoc?.exists == true {
                            // User is admin
                            AdminHomeView()
                        } else {
                            // User is driver
                            let userDoc = try? await db.collection("users").document(user.uid).getDocument()
                            if let userData = userDoc?.data() {
                                DriverHomeView(
                                    driverName: userData["firstName"] as? String ?? "",
                                    fullName: userData["fullName"] as? String ?? "",
                                    email: userData["email"] as? String ?? "",
                                    phoneNumber: userData["phoneNumber"] as? String ?? ""
                                )
                            }
                        }
                    }
                }
            }
        }
        .onAppear {
            // Check if user is already signed in
            if let user = Auth.auth().currentUser {
                firebaseService.currentUser = user
                firebaseService.isAuthenticated = true
                showingRoleSelection = false
            }
        }
    }
} 