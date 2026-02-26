# Questionnaire App

A simple Flutter application that allows users to answer a series of questions and view their submission results. The app demonstrates fundamental Flutter concepts including state management with GetX, local data persistence with Hive, and building a dynamic user interface.

## Features

- **Splash Screen**: A simple entry screen for the application.
- **Questionnaires**: Presents users with a series of questions to answer.
- **Score Calculation**: Calculates and displays the user's score upon completing a questionnaire.
- **Local Storage**: All submissions are saved locally on the device using the Hive database.
- **Submission History**: Users can view a list of their past submissions and scores.

## Getting Started

Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

- Flutter SDK: [Install Flutter](https://flutter.dev/docs/get-started/install)
- An editor like VS Code or Android Studio with the Flutter plugin.

### Installation

1. **Clone the repository**
   ```sh
   git clone <your-repository-url>
   ```
2. **Navigate to the project directory**
   ```sh
   cd questionnaire
   ```
3. **Install dependencies**
   ```sh
   flutter pub get
   ```
4. **Run the app**
   ```sh
   flutter run
   ```

## Project Structure

The project follows a modular structure, organized by feature and layer, leveraging the GetX pattern.

```
lib/
├── app/
│   ├── controllers/    # Contains the business logic for screens (GetX controllers)
│   ├── data/
│   │   ├── local/      # Local data sources (LocalStorageService using Hive)
│   │   ├── models/     # Data models (e.g., Question, Submission)
│   │   └── provider/   # Data providers (e.g., mock data)
│   ├── routes/         # Defines application routes and pages for GetX
│   └── ui/
│       ├── pages/      # UI widgets for each screen/page
│       └── utils/      # UI utilities like colors and styles
└── main.dart           # The main entry point of the application
```

## Key Dependencies

- **[get](https://pub.dev/packages/get)**: Used for state management, dependency injection, and route management.
- **[hive](https://pub.dev/packages/hive)** & **[hive_flutter](https://pub.dev/packages/hive_flutter)**: A lightweight and fast key-value database used for local storage.
- **[path_provider](https://pub.dev/packages/path_provider)**: Used to find the correct local path for storing the Hive database.

