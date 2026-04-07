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
            }
        }
        .animation(.easeInOut(duration: 0.5), value: currentScreen)
    }
}

// Enum do nawigacji
enum AppScreen {
    case loading, home, chatHistory, map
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
                    
                    Image("Wirtuś_Logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 700) // zwiększ rozmiar; @3x zapewni ostrość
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
                                .frame(width: 120, height: 120)
                                .shadow(radius: 10)
                            
                            Image("Wirtuś_Logo") // Ikona Wirtusia
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60)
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
                            icon: "map.fill",
                            color: .orange
                        ) {
                            activeScreen = .map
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

// MARK: - 3. HISTORIA CZATÓW
struct ChatHistoryView: View {
    @Binding var activeScreen: AppScreen
    
    // Przykładowe dane (Mock Data)
    let chats = [
        ChatModel(date: "Dziś, 10:30", preview: "Kiedy zaczyna się rekrutacja na informatykę?", isWirtus: false),
        ChatModel(date: "Dziś, 10:31", preview: "Rekrutacja startuje 1 czerwca. Dokumenty składasz online.", isWirtus: true),
        ChatModel(date: "Wczoraj, 18:45", preview: "Jaka jest pogoda?", isWirtus: false),
        ChatModel(date: "Wczoraj, 18:45", preview: "Nie wiem. Pytaj tylko o studia.", isWirtus: true),
        ChatModel(date: "28 Lis, 09:00", preview: "Gdzie są najlepsze imprezy?", isWirtus: false),
        ChatModel(date: "28 Lis, 09:00", preview: "Jako robot nie chodzę na imprezy, ale samorząd organizuje Juwenalia.", isWirtus: true)
    ]
    
    var body: some View {
        VStack {
            // Pasek nawigacji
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
            }
            .padding()
            .background(Color.white)
            
            // Lista
            List {
                ForEach(chats, id: \.id) { chat in
                    HStack(alignment: .top) {
                        Image(systemName: chat.isWirtus ? "robot.fill" : "person.fill")
                            .foregroundColor(chat.isWirtus ? .blue : .gray)
                            .padding(8)
                            .background(Circle().fill(chat.isWirtus ? Color.blue.opacity(0.1) : Color.gray.opacity(0.1)))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(chat.isWirtus ? "Wirtuś" : "Użytkownik")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)
                            
                            Text(chat.preview)
                                .font(.body)
                                .fixedSize(horizontal: false, vertical: true)
                            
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
        .background(Color(UIColor.systemGroupedBackground))
    }
}

struct ChatModel: Identifiable {
    let id = UUID()
    let date: String
    let preview: String
    let isWirtus: Bool
}

// MARK: - 4. MAPA LOKALIZACJI
struct WirtusMapView: View {
    @Binding var activeScreen: AppScreen
    
    // Współrzędne Politechniki Śląskiej (Gliwice)
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 50.2923, longitude: 18.6666),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Mapa
            Map(coordinateRegion: $region, annotationItems: [WirtusLocation()]) { location in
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
                        
                        Text("Tu jestem!")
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
                        Image(systemName: "building.columns.fill")
                            .foregroundColor(.gray)
                        Text("Campus Politechniki Śląskiej, Gliwice")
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
    let coordinate = CLLocationCoordinate2D(latitude: 50.2923, longitude: 18.6666)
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

// MARK: - PREVIEW
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
