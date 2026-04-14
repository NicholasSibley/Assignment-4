import SwiftUI
import FirebaseAuth

struct ContentView: View {
    @State private var user: User? = Auth.auth().currentUser

    var body: some View {
        Group {
            // Pass the user as a Binding to HomeView too
            if let currentUser = user {
                HomeView(user: $user)
            } else {
                LoginView(user: $user)
            }
        }
        .onAppear {
            user = Auth.auth().currentUser
        }
    }
}
