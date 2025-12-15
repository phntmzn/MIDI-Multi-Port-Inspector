import SwiftUI
import CoreMIDI

struct PortInspectorView: View {

    @State private var midiManager = MIDIManager()

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Port Inspector")
                .font(.largeTitle)
                .bold()
                .padding()

            VStack(alignment: .leading) {
                Text("Input Ports (\(midiManager.inputPorts.count))")
                    .font(.headline)
                List(midiManager.inputPorts.indices, id: \.self) { index in
                    let port = midiManager.inputPorts[index]
                    Text(portName(port))
                }
            }
            .padding()

            VStack(alignment: .leading) {
                Text("Output Ports (\(midiManager.outputPorts.count))")
                    .font(.headline)
                List(midiManager.outputPorts.indices, id: \.self) { index in
                    let port = midiManager.outputPorts[index]
                    Text(portName(port))
                }
            }
            .padding()

            Spacer()
        }
        .padding()
    }

    /// Helper function to get port name from MIDIEndpointRef
    func portName(_ endpoint: MIDIEndpointRef) -> String {
        var param: Unmanaged<CFString>?
        var name: String = "Unknown"
        if MIDIObjectGetStringProperty(endpoint, kMIDIPropertyName, &param) == noErr {
            name = param!.takeRetainedValue() as String
        }
        return name
    }
}

struct PortInspectorView_Previews: PreviewProvider {
    static var previews: some View {
        PortInspectorView()
    }
}
