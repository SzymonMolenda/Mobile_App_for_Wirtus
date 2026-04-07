//
//  ContentView.swift
//  WirtuśAI_IOS
//
//  Created by Szymon  Molenda on 30/11/2025.
//

import SwiftUI
import MapKit

// MARK: - GŁÓWNA STRUKTURA APLIKACJI
struct ContentView: View {
    // Stan aplikacji zarządzający aktualnym ekranem
    @State private var currentScreen: AppScreen = .loading
    
    var body: some View {
        ZStack {
            // Tło całej aplikacji
            Color("AppBackground").ignoresSafeArea()
            
            // Przełączanie widoków
            switch currentScreen {
            case .loading:
                LoadingView(activeScreen: $currentScreen)
                    .transition(.opacity)
            case .home:
                HomeView(activeScreen: $currentScreen)
                    .transition(.move(edge: .trailing))
            case .chatHistory:
                ChatHistoryView(activeScreen: $currentScreen)
                    .transition(.move(edge: .trailing))
            case .map:
                WirtusMapView(activeScreen: $currentScreen)
                    .transition(.move(edge: .trailing))
            case .eventCalendar:
                EventCalendarView(activeScreen: $currentScreen)
                    .transition(.move(edge: .trailing))
            }
        }
        .animation(.easeInOut(duration: 0.5), value: currentScreen)
    }
}

// Enum do nawigacji
enum AppScreen {
    case loading, home, chatHistory, map, eventCalendar
}

// MARK: - 1. EKRAN ŁADOWANIA (SPLASH SCREEN)
struct LoadingView: View {
    @Binding var activeScreen: AppScreen
    @State private var opacity = 0.0
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Pasek logotypów (bez okrągłych teł, powiększone)
                HStack(spacing: 20) {
                    Image("Politechnika_Logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 140) // zwiększ rozmiar; @3x zapewni ostrość
                        .accessibilityLabel("Logo Politechniki Śląskiej")
                    
                    Image("Wirtuś_AppIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 140) // zwiększ rozmiar; @3x zapewni ostrość
                        .accessibilityLabel("Logo Wirtuś")
                    
                    Image("Logo10004")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 140) // zwiększ rozmiar; @3x zapewni ostrość
                        .accessibilityLabel("Logo 10004")
                }
                .padding(.horizontal)
                
                Spacer()
                
                VStack(spacing: 10) {
                    ProgressView()
                        .scaleEffect(1.5)
                        .tint(.blue)
                    Text("Wczytywanie modułów AI...")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding(.bottom, 50)
            }
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeIn(duration: 1.0)) {
                    opacity = 1.0
                }
                // Symulacja ładowania - przejście do menu po 3 sekundach
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    activeScreen = .home
                }
            }
        }
    }
}

// MARK: - 2. STRONA GŁÓWNA (HOME)
struct HomeView: View {
    @Binding var activeScreen: AppScreen
    
    var body: some View {
        VStack(spacing: 0) {
            // Nagłówek
            HStack {
                VStack(alignment: .leading) {
                    Text("Witaj, Studencie!")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text("Panel Wirtusia")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Color.primary)
                }
                Spacer()
                // Ikona profilu użytkownika (dekoracyjna)
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .foregroundColor(.blue)
            }
            .padding(.horizontal)
            .padding(.top)
            
            ScrollView {
                VStack(spacing: 25) {
                    
                    // Sekcja awatara i opisu
                    VStack(spacing: 15) {
                        ZStack {
                            Circle()
                                .fill(LinearGradient(gradient: Gradient(colors: [Color.blue, Color.cyan]), startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 150, height: 150)
                                .shadow(radius: 10)
                            
                            Image("Wirtuś_AppIcon") // Ikona Wirtusia
                                .resizable()
                                .scaledToFit()
                                .frame(width: 110, height: 110)
                                .foregroundColor(.white)
                        }
                        
                        Text("Cześć, jestem Wirtuś!")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Jestem pomocniczym robotem Politechniki Śląskiej. Odpowiem na Twoje pytania dotyczące studiów i życia studenckiego. Pytaj śmiało, ale pamiętaj - znam się tylko na edukacji!")
                            .font(.body)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)
                            .padding(.horizontal)
                            .lineSpacing(4)
                    }
                    .padding(.vertical, 20)
                    
                    // Główne Menu - Dwa kafelki
                    VStack(spacing: 20) {
                        MenuButton(
                            title: "Historia Rozmów",
                            subtitle: "Przeglądaj czaty z Wirtusiem",
                            icon: "bubble.left.and.bubble.right.fill",
                            color: .blue
                        ) {
                            activeScreen = .chatHistory
                        }
                        
                        MenuButton(
                            title: "Lokalizacja Wirtusia",
                            subtitle: "Zobacz gdzie teraz jestem",
                            icon: "map", // zmiana ikony na kalendarz
                            color: .orange
                        ) {
                            activeScreen = .map
                        }
                        
                        MenuButton(
                            title: "Kalendarz wydarzeń",
                            subtitle: "Pamiętaj się o wydarzeniach!",
                            icon: "calendar",
                            color: .red
                        ) {
                            activeScreen = .eventCalendar
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
        .background(Color(UIColor.systemGroupedBackground))
    }
}

// Komponent przycisku menu
struct MenuButton: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 20) {
                ZStack {
                    RoundedRectangle(cornerRadius: 15)
                        .fill(color.opacity(0.15))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(color)
                }
                
                VStack(alignment: .leading, spacing: 5) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray.opacity(0.5))
            }
            .padding()
            .background(Color.white)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        }
    }
}

struct ChatAPIModel: Identifiable, Decodable {
    let id: String
    let date: String
    let preview: String
    let isWirtus: Bool
}


// MARK: - 3. HISTORIA CZATÓW
struct ChatHistoryView: View {
    @Binding var activeScreen: AppScreen
    
    @State private var chats: [ChatAPIModel] = []
    @State private var isLoading = false

    func fetchChats() {
        guard let url = URL(string: "http://wirtus.ct8.pl/getchat.php") else { return }

        isLoading = true

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let decoded = try? JSONDecoder().decode([ChatAPIModel].self, from: data) else {
                DispatchQueue.main.async { isLoading = false }
                return
            }

            DispatchQueue.main.async {
                chats = decoded.reversed() // najnowsze na górze
                isLoading = false
            }
        }.resume()
    }

    
    var body: some View {
        VStack {
            // Pasek nawigacji z odświeżaniem
            HStack {
                Button(action: { activeScreen = .home }) {
                    Image(systemName: "arrow.left.circle.fill")
                        .font(.title)
                        .foregroundColor(.blue)
                }
                Text("Archiwum Rozmów")
                    .font(.headline)
                    .padding(.leading, 10)
                Spacer()
                Button(action: fetchChats) {
                    Image(systemName: "arrow.clockwise")
                        .font(.title2)
                        .foregroundColor(.blue)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 6)
                }
                .background(Color.white.opacity(0.001)) // zapewnia łatwiejszy tap target bez zmiany wyglądu
                .contentShape(Rectangle())
            }
            .padding()
            .background(Color.white)
            
            // Lista
            List {
                ForEach(chats) { chat in
                    HStack(alignment: .top) {
                        Image(systemName: chat.isWirtus ? "robot.fill" : "person.fill")
                            .foregroundColor(chat.isWirtus ? .blue : .gray)
                            .padding(8)
                            .background(
                                Circle().fill(
                                    chat.isWirtus
                                    ? Color.blue.opacity(0.1)
                                    : Color.gray.opacity(0.1)
                                )
                            )

                        VStack(alignment: .leading, spacing: 4) {
                            Text(chat.isWirtus ? "Wirtuś" : "Użytkownik")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)

                            Text(chat.preview)
                                .font(.body)

                            Text(chat.date)
                                .font(.caption2)
                                .foregroundColor(.gray)
                                .padding(.top, 4)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .listStyle(InsetGroupedListStyle())

        }
        .onAppear {
            fetchChats()
        }
        .background(Color(UIColor.systemGroupedBackground))
    }
}

struct ChatModel: Identifiable {
    let id = UUID()
    let date: String
    let preview: String
    let isWirtus: Bool
}

struct WirtusAPIResponse: Decodable {
    let N: String
    let E: String
}


// MARK: - 4. MAPA LOKALIZACJI
struct WirtusMapView: View {
    @Binding var activeScreen: AppScreen
    
    @State private var location: WirtusLocation? = nil
    @State private var timer: Timer? = nil

    
    // Współrzędne Politechniki Śląskiej (Gliwice)
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 50.2923, longitude: 18.6666),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    
    func fetchLocation() {
        guard let url = URL(string: "http://wirtus.ct8.pl/getloc.php") else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let decoded = try? JSONDecoder().decode(WirtusAPIResponse.self, from: data),
                  let lat = Double(decoded.N),
                  let lon = Double(decoded.E) else { return }

            DispatchQueue.main.async {
                let newCoordinate = CLLocationCoordinate2D(latitude: lat, longitude: lon)

                location = WirtusLocation(coordinate: newCoordinate)
                region.center = newCoordinate
            }
        }.resume()
    }

    private var coordinateText: String {
        let coord = location?.coordinate ?? region.center
        let lat = coord.latitude
        let lon = coord.longitude
        return String(format: "N: %.6f  E: %.6f", lat, lon)
    }
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Mapa
            Map(
                coordinateRegion: $region,
                annotationItems: location.map { [$0] } ?? []
            ) { location in
                MapAnnotation(coordinate: location.coordinate) {
                    VStack {
                        Image(systemName: "robot.fill")
                            .font(.title)
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Color.blue)
                            .clipShape(Circle())
                            .overlay(
                                Circle().stroke(Color.white, lineWidth: 2)
                            )
                            .shadow(radius: 5)

                        Text("Lokalizacja Wirtusia")
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(5)
                            .background(Color.white)
                            .cornerRadius(5)
                            .shadow(radius: 2)
                    }
                }
            }
            .ignoresSafeArea()
            .onAppear {
                // pierwsze pobranie po wejściu na mapę
                fetchLocation()

                // cykliczne odpytywanie co 10 sekund
                timer = Timer.scheduledTimer(withTimeInterval: 10, repeats: true) { _ in
                    fetchLocation()
                }
            }
            .onDisappear {
                // zatrzymanie timera po opuszczeniu widoku
                timer?.invalidate()
                timer = nil
            }
            
            // Przycisk powrotu i panel informacyjny
            VStack(alignment: .leading) {
                Button(action: { activeScreen = .home }) {
                    Image(systemName: "arrow.left.circle.fill")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .shadow(radius: 3)
                }
                .padding()
                
                Spacer()
                
                // Karta informacyjna na dole mapy
                VStack(alignment: .leading, spacing: 10) {
                    Text("Aktualna lokalizacja Wirtusia")
                        .font(.headline)
                    HStack {
                        Text(coordinateText)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .cornerRadius(20, corners: [.topLeft, .topRight])
                .shadow(radius: 10)
            }
        }
    }
}

// Model lokalizacji dla mapy
struct WirtusLocation: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}


// Rozszerzenie pomocnicze do zaokrąglania rogów
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

// MARK: - 5. Kalendarz wydarzeń

struct EventCalendarView: View {
    @Binding var activeScreen: AppScreen

    @State private var selectedDate: Date = .now
    @State private var newEventTitle: String = ""
    @State private var newEventTime: Date = .now
    @State private var showAddField: Bool = false

    @State private var eventsByDay: [String: [CalendarEvent]] = [:]

    private let calendar = Calendar.current
    private let baseURL = "http://wirtus.ct8.pl"

    private let dayFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "dd-MM-yyyy"
        return df
    }()

    private let displayDateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateStyle = .full
        return df
    }()
    
    private let storageKey = "EventCalendarView.eventsByDay"

    // MARK: - BODY

    var body: some View {
        VStack(spacing: 0) {

            // Pasek nawigacji
            HStack {
                Button(action: { activeScreen = .home }) {
                    Image(systemName: "arrow.left.circle.fill")
                        .font(.title)
                        .foregroundColor(.blue)
                }
                Text("Kalendarz wydarzeń")
                    .font(.headline)
                    .padding(.leading, 10)
                Spacer()
            }
            .padding()
            .background(Color.white)

            // Kalendarz
            VStack(alignment: .leading, spacing: 12) {
                DatePicker(
                    "Wybierz datę",
                    selection: $selectedDate,
                    displayedComponents: [.date]
                )
                .datePickerStyle(.graphical)
                .padding(.horizontal)
                .onChange(of: selectedDate) { _, newValue in
                    newEventTime = merge(date: newValue, time: newEventTime)
                }

                Text(displayDateFormatter.string(from: selectedDate))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)

                if showAddField {
                    VStack(spacing: 8) {
                        TextField("Tytuł wydarzenia", text: $newEventTitle)
                            .textFieldStyle(RoundedBorderTextFieldStyle())

                        HStack {
                            Text("Godzina")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            DatePicker(
                                "",
                                selection: $newEventTime,
                                displayedComponents: [.hourAndMinute]
                            )
                            .labelsHidden()
                        }
                    }
                    .padding(.horizontal)
                }

                HStack {
                    Button {
                        showAddField.toggle()
                        if showAddField {
                            newEventTime = merge(date: selectedDate, time: Date())
                        }
                    } label: {
                        Label(showAddField ? "Anuluj" : "Dodaj wydarzenie",
                              systemImage: showAddField ? "xmark.circle.fill" : "plus.circle.fill")
                    }
                    .buttonStyle(.borderedProminent)

                    if showAddField {
                        Button {
                            addEvent()
                        } label: {
                            Label("Zapisz", systemImage: "checkmark.circle.fill")
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                        .disabled(newEventTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                    }

                    Spacer()
                }
                .padding(.horizontal)
            }
            .padding(.top, 8)
            .background(Color(UIColor.systemGroupedBackground))

            // Lista wydarzeń
            List {
                Section(header: Text("Wydarzenia")) {
                    ForEach(eventsForSelectedDate()) { event in
                        HStack {
                            Image(systemName: "calendar")
                                .foregroundColor(.red)
                            VStack(alignment: .leading) {
                                Text(event.title)
                                    .font(.body)
                                Text(event.date, style: .time)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Button {
                                removeEvent(event)
                            } label: {
                                Image(systemName: "trash.fill")
                                    .foregroundColor(.red)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .listStyle(InsetGroupedListStyle())
        }
        .background(Color(UIColor.systemGroupedBackground))
        .onAppear {
            loadEvents()
            fetchEvents()
        }
    }

    // MARK: - NETWORK

    private func fetchEvents() {
        guard let url = URL(string: "\(baseURL)/getevents.php") else { return }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data,
                  let events = try? decoder.decode([CalendarEvent].self, from: data)
            else { return }

            DispatchQueue.main.async {
                // Merge server events into local storage (server is source of truth for duplicates)
                var grouped = Dictionary(grouping: events) { dayFormatter.string(from: $0.date) }
                // Keep any purely local days too
                for (k, local) in eventsByDay {
                    grouped[k] = (grouped[k] ?? []) + local.filter { localEvent in
                        !(grouped[k] ?? []).contains(where: { $0.id == localEvent.id })
                    }
                }
                eventsByDay = grouped
                saveEvents()
            }
        }.resume()
    }

    private func sendEventToServer(_ event: CalendarEvent) {
        guard let url = URL(string: "\(baseURL)/addevent.php") else { return }

        let formatter = ISO8601DateFormatter()

        let body = [
            "id": event.id.uuidString,
            "title": event.title,
            "date": formatter.string(from: event.date),
            "api": "1"
        ]

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = body
            .map { "\($0.key)=\($0.value)" }
            .joined(separator: "&")
            .data(using: .utf8)

        URLSession.shared.dataTask(with: request).resume()
    }

    private func deleteEventFromServer(_ event: CalendarEvent) {
        guard let url = URL(string: "\(baseURL)/deleteevent.php") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = "id=\(event.id.uuidString)".data(using: .utf8)

        URLSession.shared.dataTask(with: request).resume()
    }

    // MARK: - LOGIC

    private func addEvent() {
        let title = newEventTitle.trimmingCharacters(in: .whitespaces)
        guard !title.isEmpty else { return }

        let date = merge(date: selectedDate, time: newEventTime)
        let event = CalendarEvent(id: UUID(), title: title, date: date)

        // Update local
        let k = key(for: date)
        eventsByDay[k, default: []].append(event)
        // Persist locally
        saveEvents()
        // Fire and forget server sync
        sendEventToServer(event)

        newEventTitle = ""
        showAddField = false
    }

    private func removeEvent(_ event: CalendarEvent) {
        let k = key(for: event.date)
        eventsByDay[k]?.removeAll { $0.id == event.id }
        if eventsByDay[k]?.isEmpty == true {
            eventsByDay[k] = nil
        }
        saveEvents()
        deleteEventFromServer(event)
    }

    private func eventsForSelectedDate() -> [CalendarEvent] {
        eventsByDay[key(for: selectedDate)]?
            .sorted { $0.date < $1.date } ?? []
    }

    private func key(for date: Date) -> String {
        dayFormatter.string(from: date)
    }

    private func merge(date: Date, time: Date) -> Date {
        calendar.date(
            bySettingHour: calendar.component(.hour, from: time),
            minute: calendar.component(.minute, from: time),
            second: 0,
            of: date
        ) ?? date
    }
    
    // MARK: - PERSISTENCE (UserDefaults)

    private func saveEvents() {
        do {
            let data = try JSONEncoder().encode(eventsByDay)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            // You could log the error if needed
        }
    }

    private func loadEvents() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            let decoded = try JSONDecoder().decode([String: [CalendarEvent]].self, from: data)
            eventsByDay = decoded
        } catch {
            // You could log the error if needed
        }
    }
}

struct CalendarEvent: Identifiable, Equatable, Codable {
    let id: UUID
    let title: String
    let date: Date
    
    init(id: UUID = UUID(), title: String, date: Date) {
        self.id = id
        self.title = title
        self.date = date
    }
}

// MARK: - PREVIEW
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
