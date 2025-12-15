

# MIDI Multi-Port Inspector

A macOS/iPadOS utility for inspecting all connected MIDI input and output ports.  
Provides detailed information about each port, including manufacturer, driver version, unique ID, and type (input/output).

---

## ✨ Features

- Lists all connected MIDI input and output ports
- Displays detailed information for each port
- SwiftUI-based interface for macOS/iPadOS
- Supports navigation to detailed views of individual ports
- Designed for real-time updates when devices are connected or disconnected

---

## 📁 Project Structure

```
MIDI Multi-Port Inspector/
│
├── Ports/
│   ├── PortDetail.swift       # SwiftUI view for detailed port information
│
└── README.md
```

---

## 🚀 Getting Started

1. Clone the repository  
2. Open in Xcode 15+  
3. Build and run on macOS or iPadOS
4. Use `PortDetailView` to display detailed information about a selected MIDI port:

```swift
let detailView = PortDetailView(
    portName: "External MIDI Keyboard",
    manufacturer: "Yamaha",
    driverVersion: "1.2.0",
    uniqueID: 123456,
    isInput: true
)
```

5. Integrate into your SwiftUI navigation flow for full multi-port inspection.

---

## 🧠 How It Works

- `PortDetailView` receives port metadata and presents it in a structured layout
- Shows port name, manufacturer, driver version, unique ID, and input/output status
- Can be used with lists of MIDI ports for interactive inspection

---

## 📌 Future Enhancements

- Automatically detect and update port list on device connect/disconnect
- Display active MIDI message activity per port
- Support filtering and sorting of ports
- Include vendor icons or additional metadata

---

## 📄 License

MIT License — free to use in personal or commercial projects.