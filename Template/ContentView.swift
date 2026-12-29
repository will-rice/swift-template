import SwiftUI

/// The first screen the app shows.
struct ContentView: View {
    let greeting = "Hello, World!"

    var body: some View {
        Text(greeting)
            .padding()
    }
}

#Preview {
    ContentView()
}
