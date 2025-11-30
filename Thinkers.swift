import SwiftUI

struct ContentView: View {
    @State private var searchText: String = ""
    @State private var results: [String] = []
    
    var body: some View {
        NavigationView {
            VStack {
                TextField("Search Engineering Topics...", text: $searchText, onCommit: {
                    performSearch(query: searchText)
                })
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
                
                List(results, id: \ .self) { result in
                    Text(result)
                }
            }
            .navigationTitle("Engineering Search")
        }
    }
    
    func performSearch(query: String) {
        // Mock data for demonstration
        let mockData = ["Structural Analysis", "Fluid Dynamics", "Thermodynamics", "Electrical Circuits"]
        results = mockData.filter { $0.lowercased().contains(query.lowercased()) }
    }
}

@main
struct EngineeringSearchApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}