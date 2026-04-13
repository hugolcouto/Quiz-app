# Projeto Perguntas (Flutter Quiz App)

A simple Flutter quiz application where users answer multiple-choice questions and receive a final score.

## Features

- Multiple quiz questions with predefined answer options
- Score accumulation based on selected answers
- Final result screen with total score
- Restart button to play the quiz again
- Reusable UI components for questions and buttons

## Tech Stack

- Flutter
- Dart
- Material Design widgets
w
## Project Structure

```text
lib/
	main.dart
	app/
		pergunta_app.dart
		components/
			button.dart
			question.dart
			questionario.dart
```

## Getting Started

### Prerequisites

- Flutter SDK installed
- A configured device/emulator/simulator

Check your setup:

```bash
flutter doctor
```

### Installation

1. Clone this repository.
2. Install dependencies:

```bash
flutter pub get
```

### Run the App

```bash
flutter run
```

## Build

Generate release builds for different platforms:

```bash
flutter build apk
flutter build ios
flutter build web
```

## How It Works

- The quiz data is stored in `PerguntaAppState` as a list of questions and answers.
- Each answer carries a score value.
- When a user taps an answer button:
  - The score is updated.
  - The next question is shown.
- After the last question, the app displays the final score and allows restarting.

## Learning Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Codelab](https://docs.flutter.dev/get-started/codelab)
- [Dart Language Tour](https://dart.dev/language)
