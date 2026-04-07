# Wirtuś Mobile App

**Wirtuś** is an iOS mobile application developed in Swift using SwiftUI. It serves as a companion app for "Wirtuś", a helpful student-assistant robot at the **Silesian University of Technology (Politechnika Śląska)**. The app allows students to keep track of the robot's location, view chat histories, and manage a synced academic calendar.

## 📱 Features

The application consists of a modern, easy-to-use SwiftUI interface with the following main features:

* **🤖 Home Dashboard:** A welcoming interface introducing Wirtuś, the educational assistant robot.
* **💬 Chat History (Historia Rozmów):** Allows users to browse previous conversations and interactions with the Wirtuś robot. The data is fetched dynamically from an external API.
* **🗺️ Live Location Tracking (Lokalizacja Wirtusia):** Displays the robot's real-time location on an interactive map. It pings the server to update the coordinates dynamically using Apple's MapKit.
* **📅 Event Calendar (Kalendarz wydarzeń):** A fully functional event calendar where students can add, view, and delete upcoming academic events. It features two-way synchronization: saving data locally using `UserDefaults` and syncing with a remote server.

## 🛠️ Tech Stack

* **Platform:** iOS
* **Language:** Swift 5.0
* **Framework:** SwiftUI
* **Map Integration:** MapKit
* **Networking:** `URLSession` for API communication

## 🔌 API Endpoints

The app communicates with a backend hosted at `wirtus.ct8.pl` to synchronize data. 

* `GET /getchat.php` - Fetches the chat history.
* `GET /getloc.php` - Retrieves the current GPS coordinates of the robot.
* `GET /getevents.php` - Fetches the list of saved events.
* `POST /addevent.php` - Adds a new event to the calendar.
* `POST /deleteevent.php` - Removes an event from the calendar.

*(Note: The app allows HTTP connections to the `wirtus.ct8.pl` domain by utilizing an exception in the `Info.plist` for App Transport Security (ATS).)*

## 🚀 Getting Started

### Prerequisites
* A Mac running macOS.
* **Xcode 16** or newer (as targeted by the `.pbxproj`).
* iOS Deployment Target: **iOS 16.0**

### Installation
1. Clone the repository to your local machine.
2. Open the `Mobile_App_Wirtuś.xcodeproj` file in Xcode.
3. Select your target device or simulator (iPhone/iPad).
4. Build and run the project (`Cmd + R`).

## 🎨 Assets & Design
The app contains custom assets, including:
* App Icons and the Wirtuś robot avatars.
* The Silesian University of Technology (Politechnika Śląska) crest.
* A custom `AccentColor` tailored to the university's and robot's branding.
