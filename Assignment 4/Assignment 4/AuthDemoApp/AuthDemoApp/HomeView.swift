import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @Binding var user: User? 

    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome to the home screen!")
                .font(.largeTitle)

            // Access user through the binding
            Text(user?.email ?? "No Email")

            Button("Logout") {
                logout()
            }
        }
        .padding()
    }

    func logout() {
        do {
            try Auth.auth().signOut()
            user = nil
        } catch {
            print("Error signing out")
        }
    }
}
