# **Travel & Experience App** 

A pixel-perfect implementation of the provided Figma design, featuring advanced animations, clean architecture, and robust state management.

# 🚀 Features
1. Pixel-Perfect UI: Every margin, color, and font weight matches the Figma design precisely.

2. Splash Transition: A custom-animated splash screen using flutter_animate for a premium feel.

3. Clean Architecture: Organized by features (Feature-first) to ensure scalability and maintainability.

4. State Management: Implemented using Riverpod for reactive and testable state handling.

5. Custom Transitions: Smooth Hero animations for shared element transitions between splash screen

# 🛠 Tech Stack

1. Framework: Flutter

2. State Management: Riverpod

3. Animations: Flutter Animate & Hero API

# 📁 Project Structure

lib/
├── core/
│   ├── constants/        # AppColors, imageAssets
│   └── transitions/      # animation file
├── features/
│   ├── splash/           # Splash screen & entry animations
│   ├── home/             # Home dashboard & nested lists
│── routes/
└── main.dart             # App entry point & ProviderScope

# ⚙️ Installation & Setup

1. Clone the repository: git clone https://github.com/shivsanghvi009/task_traveltekpro_flutter.git
2. Install dependencies: flutter pub get
3. Run the app: flutter run