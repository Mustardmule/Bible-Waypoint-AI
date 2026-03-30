# Bible Waypoint - Swift/SwiftUI Translation Example

This document shows how the React/TypeScript code translates to Swift/SwiftUI, demonstrating the key architectural patterns and components.

---

## Data Models

### React (TypeScript)
```typescript
interface Moment {
  id: string;
  title: string;
  preview: string;
  timestamp: Date;
  userInput: string;
}

type AppState = 'input' | 'generated' | 'clarification' | 'reading' | 'settings';
```

### Swift
```swift
struct Moment: Identifiable, Codable {
    let id: String
    let title: String
    let preview: String
    let timestamp: Date
    let userInput: String
}

enum AppState {
    case input
    case generated
    case clarification
    case reading
    case settings
}
```

---

## Main App Component

### React (App.tsx)
```typescript
export default function App() {
  const [state, setState] = useState<AppState>('input');
  const [moments, setMoments] = useState<Moment[]>([...]);
  const [currentMomentId, setCurrentMomentId] = useState<string | null>(null);
  const [showHistory, setShowHistory] = useState(false);
  
  // ... handlers
  
  return (
    <div className="relative w-full min-h-screen bg-gradient-to-br from-amber-100...">
      <InputState 
        isCompressed={state === 'generated'}
        onSubmit={handleSubmit}
        onHistory={handleHistory}
      />
      {state === 'generated' && <GeneratedExperience />}
      <HistoryPanel isOpen={showHistory} />
    </div>
  );
}
```

### Swift (ContentView.swift)
```swift
struct ContentView: View {
    @State private var appState: AppState = .input
    @State private var moments: [Moment] = []
    @State private var currentMomentId: String?
    @State private var showHistory = false
    @State private var userInput = ""
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(hex: "#FEF3C7"), // amber-100
                    Color(hex: "#FFEDD5"), // orange-50
                    Color(hex: "#DBEAFE")  // blue-100
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Background Image
            Image("mountains-background")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .opacity(0.4)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Input State (always rendered, but compressed when generated)
                InputStateView(
                    isCompressed: appState == .generated,
                    onSubmit: handleSubmit,
                    onHistory: { showHistory = true }
                )
                
                // Generated Experience (expands below input)
                if appState == .generated {
                    GeneratedExperienceView(userInput: userInput)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
                
                Spacer()
            }
        }
        .sheet(isPresented: $showHistory) {
            HistoryPanelView(
                moments: $moments,
                currentMomentId: $currentMomentId,
                onSelectMoment: handleSelectMoment,
                onNewMoment: handleNewMoment
            )
            .presentationDetents([.large])
            .presentationDragIndicator(.hidden)
        }
    }
    
    private func handleSubmit(input: String) {
        userInput = input
        
        // Create new moment
        let newMoment = Moment(
            id: UUID().uuidString,
            title: String(input.prefix(30)),
            preview: "Come to me, all who are weary...",
            timestamp: Date(),
            userInput: input
        )
        
        moments.insert(newMoment, at: 0)
        currentMomentId = newMoment.id
        
        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
            appState = .generated
        }
    }
    
    private func handleSelectMoment(_ moment: Moment) {
        currentMomentId = moment.id
        userInput = moment.userInput
        
        withAnimation(.spring()) {
            appState = .generated
            showHistory = false
        }
    }
    
    private func handleNewMoment() {
        currentMomentId = nil
        userInput = ""
        
        withAnimation(.spring()) {
            appState = .input
            showHistory = false
        }
    }
}
```

---

## Input State Component

### React (InputState.tsx)
```typescript
export function InputState({ isCompressed, onSubmit, onHistory }: InputStateProps) {
  const [input, setInput] = useState('');

  return (
    <motion.div
      className="px-6 pt-16 pb-8"
      animate={{
        paddingTop: isCompressed ? 16 : 64,
        paddingBottom: isCompressed ? 16 : 32
      }}
    >
      <motion.div className="flex items-center justify-between mb-16">
        <button onClick={onHistory}>
          <Menu className="w-5 h-5" />
        </button>
        <div className="flex items-center gap-2">
          <Compass className="w-5 h-5" />
          <h1>Waypoint</h1>
        </div>
      </motion.div>
      
      <textarea
        value={input}
        onChange={(e) => setInput(e.target.value)}
        placeholder="What's on your heart?"
      />
    </motion.div>
  );
}
```

### Swift (InputStateView.swift)
```swift
struct InputStateView: View {
    let isCompressed: Bool
    let onSubmit: (String) -> Void
    let onHistory: () -> Void
    
    @State private var input = ""
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: onHistory) {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 20, weight: .light))
                        .foregroundColor(Color(hex: "#78350F").opacity(0.4))
                }
                
                Spacer()
                
                HStack(spacing: 8) {
                    Image(systemName: "location")
                        .font(.system(size: 20, weight: .light))
                        .foregroundColor(Color(hex: "#B45309").opacity(0.6))
                    
                    Text("Waypoint")
                        .font(.system(size: 18))
                        .tracking(0.5)
                        .foregroundColor(Color(hex: "#78350F").opacity(0.8))
                }
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 20, weight: .light))
                        .foregroundColor(Color(hex: "#78350F").opacity(0.4))
                        .rotationEffect(.degrees(90))
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, isCompressed ? 16 : 64)
            .padding(.bottom, isCompressed ? 16 : 48)
            .animation(.spring(response: 0.5, dampingFraction: 0.8), value: isCompressed)
            
            // Main Question
            VStack(spacing: 16) {
                Text(isCompressed ? "Your Moment" : "What's on your heart?")
                    .font(.system(size: isCompressed ? 20 : 28, weight: .light))
                    .foregroundColor(Color(hex: "#78350F").opacity(0.9))
                    .multilineTextAlignment(.center)
                    .animation(.spring(), value: isCompressed)
                
                if !isCompressed {
                    Text("Share what you're feeling, needing, or going through")
                        .font(.system(size: 15))
                        .foregroundColor(Color(hex: "#78350F").opacity(0.6))
                        .multilineTextAlignment(.center)
                        .transition(.opacity.combined(with: .scale))
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
            
            // Text Input
            ZStack(alignment: .topLeading) {
                if input.isEmpty {
                    Text("I'm feeling...")
                        .font(.system(size: 17))
                        .foregroundColor(Color(hex: "#78350F").opacity(0.3))
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                }
                
                TextEditor(text: $input)
                    .font(.system(size: 17))
                    .foregroundColor(Color(hex: "#78350F"))
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .focused($isInputFocused)
            }
            .frame(minHeight: isCompressed ? 60 : 120)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.7))
                    .shadow(color: Color.black.opacity(0.05), radius: 10, y: 4)
            )
            .padding(.horizontal, 24)
            .animation(.spring(), value: isCompressed)
            
            // Submit Button
            if !input.isEmpty {
                Button(action: { 
                    onSubmit(input)
                    input = ""
                    isInputFocused = false
                }) {
                    Text("Continue")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(hex: "#78350F").opacity(0.9))
                        )
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.spring(), value: input.isEmpty)
    }
}
```

---

## History Panel Component

### React (HistoryPanel.tsx)
```typescript
export function HistoryPanel({ isOpen, onClose, moments, onSelectMoment, onNewMoment }) {
  if (!isOpen) return null;

  return (
    <motion.div
      className="fixed inset-0 z-50 flex"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
    >
      <div className="absolute inset-0 bg-slate-900/20" onClick={onClose} />
      
      <motion.div
        className="relative w-full max-w-sm bg-gradient-to-br from-white..."
        initial={{ x: '-100%' }}
        animate={{ x: 0 }}
      >
        {/* Header with New Moment button */}
        {/* Moments list */}
      </motion.div>
    </motion.div>
  );
}
```

### Swift (HistoryPanelView.swift)
```swift
struct HistoryPanelView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var moments: [Moment]
    @Binding var currentMomentId: String?
    let onSelectMoment: (Moment) -> Void
    let onNewMoment: () -> Void
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                LinearGradient(
                    colors: [
                        Color.white,
                        Color(hex: "#FEF3C7").opacity(0.3),
                        Color(hex: "#FEF3C7").opacity(0.4)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // New Moment Button
                    Button(action: onNewMoment) {
                        HStack(spacing: 8) {
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .semibold))
                            Text("New Moment")
                                .font(.system(size: 16, weight: .medium))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(hex: "#78350F").opacity(0.9))
                        )
                        .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    .padding(.bottom, 24)
                    
                    // Moments List
                    if moments.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "message")
                                .font(.system(size: 48, weight: .ultraLight))
                                .foregroundColor(Color(hex: "#78350F").opacity(0.2))
                            
                            Text("Your spiritual moments\nwill appear here")
                                .font(.system(size: 16))
                                .foregroundColor(Color(hex: "#78350F").opacity(0.5))
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxHeight: .infinity)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 24, pinnedViews: [.sectionHeaders]) {
                                ForEach(groupedMoments.keys.sorted(by: sortDates), id: \.self) { dateKey in
                                    Section {
                                        ForEach(groupedMoments[dateKey] ?? []) { moment in
                                            MomentRowView(
                                                moment: moment,
                                                isSelected: currentMomentId == moment.id,
                                                onTap: { onSelectMoment(moment) }
                                            )
                                        }
                                    } header: {
                                        HStack(spacing: 8) {
                                            Image(systemName: "calendar")
                                                .font(.system(size: 12, weight: .light))
                                            Text(dateKey.uppercased())
                                                .font(.system(size: 11, weight: .medium))
                                                .tracking(1)
                                        }
                                        .foregroundColor(Color(hex: "#78350F").opacity(0.5))
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.vertical, 8)
                                        .padding(.horizontal, 24)
                                        .background(
                                            LinearGradient(
                                                colors: [
                                                    Color.white.opacity(0.8),
                                                    Color(hex: "#FEF3C7").opacity(0.2)
                                                ],
                                                startPoint: .top,
                                                endPoint: .bottom
                                            )
                                        )
                                    }
                                }
                            }
                            .padding(.vertical, 8)
                        }
                    }
                }
            }
            .navigationTitle("Your Waypoints")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Color(hex: "#78350F").opacity(0.6))
                    }
                }
            }
        }
    }
    
    private var groupedMoments: [String: [Moment]] {
        Dictionary(grouping: moments) { moment in
            formatDate(moment.timestamp)
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) {
            return "Today"
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "MMM d"
            return formatter.string(from: date)
        }
    }
    
    private func sortDates(_ date1: String, _ date2: String) -> Bool {
        let order = ["Today", "Yesterday"]
        if order.contains(date1) && order.contains(date2) {
            return order.firstIndex(of: date1)! < order.firstIndex(of: date2)!
        } else if order.contains(date1) {
            return true
        } else if order.contains(date2) {
            return false
        }
        return date1 > date2
    }
}

struct MomentRowView: View {
    let moment: Moment
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                Text(moment.title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "#78350F").opacity(0.9))
                    .lineLimit(1)
                
                Text(moment.preview)
                    .font(.system(size: 13))
                    .foregroundColor(Color(hex: "#78350F").opacity(0.6))
                    .lineLimit(2)
                
                Text(moment.timestamp, style: .time)
                    .font(.system(size: 12))
                    .foregroundColor(Color(hex: "#78350F").opacity(0.4))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(isSelected ? 0.8 : 0.6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(
                                Color(hex: "#B45309").opacity(isSelected ? 0.3 : 0),
                                lineWidth: 2
                            )
                    )
            )
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 24)
    }
}
```

---

## Color Extension Helper

```swift
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
```

---

## Key Differences & Notes

### State Management
- React: `useState` hooks
- Swift: `@State` property wrappers, `@Binding` for two-way data flow

### Animations
- React: Motion (Framer Motion) with explicit initial/animate props
- Swift: `.animation()` modifier with automatic interpolation, `.transition()` for enter/exit

### Styling
- React: Tailwind CSS classes as strings
- Swift: ViewModifiers chained with dot notation (more type-safe)

### Navigation
- React: Conditional rendering with motion animations
- Swift: `.sheet()`, `.fullScreenCover()`, `NavigationView` for native patterns

### Lists
- React: `.map()` over arrays with keys
- Swift: `ForEach` with `Identifiable` protocol

### Persistence (Future)
- React: Would use localStorage or Supabase
- Swift: UserDefaults for simple data, Core Data or SwiftData for complex models

### Fonts
- React: Google Fonts (Crimson Pro)
- Swift: Custom fonts bundled in app or use SF Pro system font with styling

---

## Project Structure (Swift/SwiftUI)

```
BibleWaypoint/
├── BibleWaypointApp.swift          // App entry point
├── Models/
│   ├── Moment.swift
│   └── AppState.swift
├── Views/
│   ├── ContentView.swift           // Main app view (like App.tsx)
│   ├── InputStateView.swift
│   ├── GeneratedExperienceView.swift
│   ├── HistoryPanelView.swift
│   ├── ClarificationOverlayView.swift
│   ├── ReadingModeView.swift
│   └── SettingsPanelView.swift
├── ViewModels/
│   └── WaypointViewModel.swift     // Optional: for complex state logic
├── Extensions/
│   └── Color+Hex.swift
└── Assets.xcassets/
    └── mountains-background.imageset/
```

---

## Next Steps for Swift Implementation

1. **Create Xcode Project**: iOS App with SwiftUI
2. **Add Custom Fonts**: Bundle Crimson Pro font files
3. **Implement Core Views**: Start with ContentView and InputStateView
4. **Add Persistence**: Use SwiftData or Core Data for moments
5. **Implement Animations**: Use SwiftUI's spring animations
6. **Add Accessibility**: VoiceOver support, Dynamic Type
7. **Test on Device**: Ensure smooth 60fps animations

The architecture translates beautifully to Swift/SwiftUI, and the native iOS patterns will make it feel even more polished!
