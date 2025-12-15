import SwiftUI
import CoreMIDI

/// Displays detailed information about a MIDI port
struct PortDetailView: View {
    
    let portName: String
    let manufacturer: String
    let driverVersion: String
    let uniqueID: Int32
    let isInput: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(portName)
                .font(.largeTitle.bold())
            
            HStack {
                Text("Manufacturer:")
                    .font(.headline)
                Text(manufacturer)
            }
            
            HStack {
                Text("Driver Version:")
                    .font(.headline)
                Text(driverVersion)
            }
            
            HStack {
                Text("Unique ID:")
                    .font(.headline)
                Text("\(uniqueID)")
            }
            
            HStack {
                Text("Port Type:")
                    .font(.headline)
                Text(isInput ? "Input" : "Output")
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("MIDI Port Detail")
    }
}

#Preview {
    PortDetailView(
        portName: "External MIDI Keyboard",
        manufacturer: "Yamaha",
        driverVersion: "1.2.0",
        uniqueID: 123456,
        isInput: true
    )
}
