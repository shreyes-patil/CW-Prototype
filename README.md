

A high-fidelity, production-grade iOS replica of the ChadWallet application, built with **SwiftUI** and designed for **scalability** using **Clean Architecture**.

## Architecture & Scalability

This project moves beyond a simple UI clone by implementing a robust engineering foundation designed for large teams and long-term maintenance.

### 1. Clean Architecture + MVVM
The codebase is strictly layered to enforce separation of concerns:

*   **Domain Layer (Pure Logic)**: 
    *   Contains `Entities` (e.g., `Token`) and `UseCases`.
    *   **Crucial**: This layer has *zero* dependencies on UI frameworks or Data storage details. It defines the "business rules".
*   **Data Layer (Infrastructure)**:
    *   Implements the Repository protocols defined in the Domain.
    *   Handles data retrieval (simulated API calls). This isolates "how data is fetched" from "how data is used".
*   **Presentation Layer (UI)**:
    *   Uses **MVVM** (Model-View-ViewModel).
    *   ViewModels transform Domain data into UI-ready state (`@Published` properties).
    *   Views are purely declarative and reactive.

### 2. Feature-Based Modularization
To support scalability, the project structure is reorganized into **Core** and **Features**:

```text
CW/
├── Core/               # Shared logic used across the app
│   ├── Domain/         # Entities, Use Cases, Repository Interfaces
│   ├── Data/           # Repository Implementations, Data Sources
│   └── Theme/          # Shared Design System (Colors, Fonts)
│
└── Features/           # Self-contained feature modules
    ├── Home/           # Home Screen & Logic
    ├── Detail/         # Token Detail & Chart Logic
    ├── Account/        # Account Management
    ├── Discover/       # Discovery Feed
    ├── Memes/          # Meme Feed
    └── Settings/       # App Settings
```

**Why this matters for scalability:**
*   **Isolation**: Features are decoupled. Developing the "Account" screen doesn't break the "Home" screen.
*   **Parallel Development**: Multiple engineers can work on different `Feature` folders simultaneously with minimal merge conflicts.
*   **Reusability**: The `Core` module ensures that Domain logic and Theme constants are consistent everywhere.

## Key Features

### 1. Interactive Chart Engine
A custom-built interactive line chart (no 3rd party libraries) that demonstrates advanced SwiftUI geometry and gesture handling.
*   **Smooth Scrubbing**: A `DragGesture` maps touch coordinates to the nearest data point.
*   **Tactile Feedback**: Updates price labels in real-time as you drag.

### 2. Dynamic "Sentiment" Theming
The app's UI adapts emotionally to the market data:
*   **Green Theme**: Used when a token is up (e.g., DUCKOFF). The chart, indicators, and tabs glow green.
*   **Red Theme**: Used when a token is down (e.g., Wrapped SOL). The entire color scheme shifts to red to indicate loss/panic.

### 3. Pixel-Perfect Layouts
*   **Stats Grid**: Implemented a rigid 2-column grid system to match the exact Android reference specifications.
*   **Custom Tab Bars**: Built fully custom scrollable top tabs and distinct bottom navigation.
