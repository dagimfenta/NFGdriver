import SwiftUI
import FirebaseFirestore

struct DriverListView: View {
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.presentationMode) var presentationMode
    @StateObject private var firebaseService = FirebaseService.shared
    @State private var drivers: [Driver] = []
    @State private var isLoading = true
    @State private var searchText = ""
    
    var filteredDrivers: [Driver] {
        if searchText.isEmpty {
            return drivers
        }
        return drivers.filter { driver in
            driver.fullName.localizedCaseInsensitiveContains(searchText) ||
            driver.email.localizedCaseInsensitiveContains(searchText) ||
            driver.phoneNumber.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        ZStack {
            Color.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header with close button
                HStack {
                    Spacer()
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 20, weight: .light))
                            .foregroundColor(.secondaryTextColor(for: colorScheme))
                    }
                    .padding()
                }
                
                // Title
                Text("Driver List")
                    .font(.baskervilleMedium(size: 28))
                    .foregroundColor(.nfgBlue)
                    .padding(.bottom, 20)
                
                // Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search drivers...", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                }
                .padding()
                .background(Color.secondaryBackgroundColor(for: colorScheme))
                .cornerRadius(10)
                .padding(.horizontal)
                .padding(.bottom, 20)
                
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .nfgBlue))
                } else if filteredDrivers.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "person.2.slash")
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                        Text("No drivers found")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.gray)
                    }
                } else {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(filteredDrivers) { driver in
                                DriverRow(driver: driver)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            loadDrivers()
        }
    }
    
    private func loadDrivers() {
        let db = Firestore.firestore()
        db.collection("users")
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error fetching drivers: \(error)")
                    return
                }
                
                guard let documents = snapshot?.documents else { return }
                
                drivers = documents.compactMap { document -> Driver? in
                    let data = document.data()
                    return Driver(
                        id: document.documentID,
                        firstName: data["firstName"] as? String ?? "",
                        lastName: data["lastName"] as? String ?? "",
                        fullName: data["fullName"] as? String ?? "",
                        email: data["email"] as? String ?? "",
                        phoneNumber: data["phoneNumber"] as? String ?? ""
                    )
                }
                
                isLoading = false
            }
    }
}

struct Driver: Identifiable {
    let id: String
    let firstName: String
    let lastName: String
    let fullName: String
    let email: String
    let phoneNumber: String
}

struct DriverRow: View {
    let driver: Driver
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(driver.fullName)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(.textColor(for: colorScheme))
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.gray)
            }
            
            Text(driver.email)
                .font(.system(size: 15))
                .foregroundColor(.secondaryTextColor(for: colorScheme))
            
            Text(driver.phoneNumber)
                .font(.system(size: 15))
                .foregroundColor(.secondaryTextColor(for: colorScheme))
        }
        .padding()
        .background(Color.secondaryBackgroundColor(for: colorScheme))
        .cornerRadius(12)
    }
} 