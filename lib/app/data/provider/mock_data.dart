import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../models/question_model.dart';
import '../models/questionnaire_model.dart';

List<Question> _parseQuestions(String jsonStr) {
  final List<dynamic> data = json.decode(jsonStr);
  return data.map((json) => Question.fromJson(json)).toList();
}

class MockData {
  static List<Questionnaire> getQuestionnaires() {
    return [
      Questionnaire(
          id: "1",
          title: "Flutter Basics",
          description: "Test your fundamental knowledge of Flutter."),
      Questionnaire(
          id: "2",
          title: "Async in Dart",
          description: "Questions about asynchronous programming in Dart."),
      Questionnaire(
          id: "3",
          title: "State Management",
          description: "A quiz on different state management approaches."),
      Questionnaire(
          id: "4",
          title: "Async Widgets",
          description: "Questions about FutureBuilder and StreamBuilder."),
      Questionnaire(
          id: "5",
          title: "Flutter Performance",
          description: "Test your knowledge on performance optimization."),
      Questionnaire(
          id: "6",
          title: "Null Safety",
          description: "Questions about Dart's null safety features."),
      Questionnaire(
          id: "7",
          title: "Widget Internals",
          description: "A quiz on how Flutter works under the hood."),
      Questionnaire(
          id: "8",
          title: "Widget Lifecycle",
          description: "Questions on the lifecycle of StatefulWidgets."),
      Questionnaire(
          id: "9",
          title: "Dart Types",
          description: "Test your knowledge of Dart's type system."),
      Questionnaire(
          id: "10",
          title: "Core Concepts",
          description: "A quiz on core Flutter and Dart concepts."),
    ];
  }

  static Future<List<Question>> getQuestions(String questionnaireId) async {
    final allQuestions = await _getAllQuestions();
    return allQuestions
        .where((q) => q.questionnaireId == questionnaireId)
        .toList();
  }

  static Future<List<Question>> _getAllQuestions() async {
    return compute(_parseQuestions, questionsJson);
  }

  static const String questionsJson = '''
  [
    {
      "id": "1",
      "questionnaireId": "1",
      "question": "What is Flutter primarily used for?",
      "options": ["Web Development", "Mobile UI Development", "Database Management", "Game Engine"],
      "correctAnswer": "Mobile UI Development"
    },
    {
      "id": "2",
      "questionnaireId": "1",
      "question": "Which language is used by Flutter?",
      "options": ["Kotlin", "Swift", "Dart", "Java"],
      "correctAnswer": "Dart"
    },
    {
      "id": "3",
      "questionnaireId": "1",
      "question": "What is a widget in Flutter?",
      "options": ["A database", "A UI element", "A network call", "A package manager"],
      "correctAnswer": "A UI element"
    },
    {
      "id": "4",
      "questionnaireId": "1",
      "question": "Which widget is immutable?",
      "options": ["StatefulWidget", "StatelessWidget", "InheritedWidget", "Container"],
      "correctAnswer": "StatelessWidget"
    },
    {
      "id": "5",
      "questionnaireId": "1",
      "question": "What method builds UI in Flutter?",
      "options": ["create()", "render()", "build()", "init()"],
      "correctAnswer": "build()"
    },
    {
      "id": "6",
      "questionnaireId": "2",
      "question": "Which keyword enables async programming in Dart?",
      "options": ["sync", "await", "async", "future"],
      "correctAnswer": "async"
    },
    {
      "id": "7",
      "questionnaireId": "2",
      "question": "What does await do?",
      "options": ["Stops app", "Waits for Future", "Creates thread", "Refreshes UI"],
      "correctAnswer": "Waits for Future"
    },
    {
      "id": "8",
      "questionnaireId": "2",
      "question": "Future represents:",
      "options": ["Past value", "Synchronous value", "Delayed value", "Error handler"],
      "correctAnswer": "Delayed value"
    },
    {
      "id": "9",
      "questionnaireId": "2",
      "question": "Which function runs heavy tasks?",
      "options": ["async()", "compute()", "delay()", "spawn()"],
      "correctAnswer": "compute()"
    },
    {
      "id": "10",
      "questionnaireId": "2",
      "question": "Streams are used for:",
      "options": ["Single value", "Multiple async values", "UI layout", "Routing"],
      "correctAnswer": "Multiple async values"
    },
    {
      "id": "11",
      "questionnaireId": "3",
      "question": "Which state management is reactive?",
      "options": ["setState", "Provider", "Riverpod", "All"],
      "correctAnswer": "All"
    },
    {
      "id": "12",
      "questionnaireId": "3",
      "question": "Bloc stands for:",
      "options": ["Business Logic Component", "Basic Logic Class", "Binary Logic Core", "Backend Logic Code"],
      "correctAnswer": "Business Logic Component"
    },
    {
      "id": "13",
      "questionnaireId": "3",
      "question": "Provider is built on:",
      "options": ["InheritedWidget", "Stream", "Future", "Isolate"],
      "correctAnswer": "InheritedWidget"
    },
    {
      "id": "14",
      "questionnaireId": "3",
      "question": "Riverpod improves Provider by:",
      "options": ["Removing BuildContext dependency", "Adding widgets", "Removing async", "None"],
      "correctAnswer": "Removing BuildContext dependency"
    },
    {
      "id": "15",
      "questionnaireId": "3",
      "question": "GetX combines:",
      "options": ["State + DI + Routing", "Only UI", "Only DI", "Only Routing"],
      "correctAnswer": "State + DI + Routing"
    },
    {
      "id": "16",
      "questionnaireId": "4",
      "question": "Which widget listens to streams?",
      "options": ["FutureBuilder", "StreamBuilder", "Container", "Scaffold"],
      "correctAnswer": "StreamBuilder"
    },
    {
      "id": "17",
      "questionnaireId": "4",
      "question": "FutureBuilder rebuilds when:",
      "options": ["Future completes", "App resumes", "UI changes", "Never"],
      "correctAnswer": "Future completes"
    },
    {
      "id": "18",
      "questionnaireId": "4",
      "question": "Snapshot contains:",
      "options": ["Only data", "Data + state", "Only errors", "None"],
      "correctAnswer": "Data + state"
    },
    {
      "id": "19",
      "questionnaireId": "4",
      "question": "ConnectionState.done means:",
      "options": ["Loading", "Waiting", "Completed", "Error"],
      "correctAnswer": "Completed"
    },
    {
      "id": "20",
      "questionnaireId": "4",
      "question": "StreamBuilder is ideal for:",
      "options": ["Realtime updates", "One-time fetch", "Animations", "Routing"],
      "correctAnswer": "Realtime updates"
    },
    {
      "id": "21",
      "questionnaireId": "5",
      "question": "What improves app performance?",
      "options": ["Tree shaking", "Hot reload", "Widgets", "Layouts"],
      "correctAnswer": "Tree shaking"
    },
    {
      "id": "22",
      "questionnaireId": "5",
      "question": "Impeller replaces:",
      "options": ["Dart VM", "Skia", "Flutter Engine", "Widgets"],
      "correctAnswer": "Skia"
    },
    {
      "id": "23",
      "questionnaireId": "5",
      "question": "Hot reload preserves:",
      "options": ["State", "Memory", "BuildContext", "Dependencies"],
      "correctAnswer": "State"
    },
    {
      "id": "24",
      "questionnaireId": "5",
      "question": "Hot restart resets:",
      "options": ["State", "UI only", "Dependencies only", "Nothing"],
      "correctAnswer": "State"
    },
    {
      "id": "25",
      "questionnaireId": "5",
      "question": "Release builds are:",
      "options": ["Debuggable", "Optimized", "Slow", "Unsafe"],
      "correctAnswer": "Optimized"
    },
    {
      "id": "26",
      "questionnaireId": "6",
      "question": "Null safety prevents:",
      "options": ["UI errors", "Null reference errors", "Network errors", "Layout issues"],
      "correctAnswer": "Null reference errors"
    },
    {
      "id": "27",
      "questionnaireId": "6",
      "question": "Which allows null?",
      "options": ["int", "int?", "late int", "final int"],
      "correctAnswer": "int?"
    },
    {
      "id": "28",
      "questionnaireId": "6",
      "question": "late keyword means:",
      "options": ["Nullable", "Initialized later", "Immutable", "Async"],
      "correctAnswer": "Initialized later"
    },
    {
      "id": "29",
      "questionnaireId": "6",
      "question": "Required keyword ensures:",
      "options": ["Null value", "Mandatory parameter", "Optional parameter", "Constant"],
      "correctAnswer": "Mandatory parameter"
    },
    {
      "id": "30",
      "questionnaireId": "6",
      "question": "Default Dart variables are:",
      "options": ["Nullable", "Non-nullable", "Dynamic", "Final"],
      "correctAnswer": "Non-nullable"
    },
    {
      "id": "31",
      "questionnaireId": "7",
      "question": "BuildContext represents:",
      "options": ["Widget state", "Widget location", "Theme", "Navigator"],
      "correctAnswer": "Widget location"
    },
    {
      "id": "32",
      "questionnaireId": "7",
      "question": "Keys help Flutter:",
      "options": ["Store data", "Identify widgets", "Navigate", "Animate"],
      "correctAnswer": "Identify widgets"
    },
    {
      "id": "33",
      "questionnaireId": "7",
      "question": "GlobalKey allows:",
      "options": ["Access widget state", "Better layout", "Async calls", "Routing"],
      "correctAnswer": "Access widget state"
    },
    {
      "id": "34",
      "questionnaireId": "7",
      "question": "Element tree stores:",
      "options": ["State", "UI only", "Data", "Routes"],
      "correctAnswer": "State"
    },
    {
      "id": "35",
      "questionnaireId": "7",
      "question": "Widget tree is:",
      "options": ["Mutable", "Immutable", "Stateful", "Dynamic"],
      "correctAnswer": "Immutable"
    },
    {
      "id": "36",
      "questionnaireId": "8",
      "question": "Which handles lifecycle?",
      "options": ["Navigator", "WidgetsBindingObserver", "Theme", "MediaQuery"],
      "correctAnswer": "WidgetsBindingObserver"
    },
    {
      "id": "37",
      "questionnaireId": "8",
      "question": "AppLifecycleState.paused means:",
      "options": ["Closed", "Background", "Foreground", "Error"],
      "correctAnswer": "Background"
    },
    {
      "id": "38",
      "questionnaireId": "8",
      "question": "dispose() is used for:",
      "options": ["UI build", "Cleanup resources", "Navigation", "Initialization"],
      "correctAnswer": "Cleanup resources"
    },
    {
      "id": "39",
      "questionnaireId": "8",
      "question": "initState() runs:",
      "options": ["Once", "Every build", "On dispose", "Never"],
      "correctAnswer": "Once"
    },
    {
      "id": "40",
      "questionnaireId": "8",
      "question": "setState triggers:",
      "options": ["Dispose", "Rebuild", "Restart", "Error"],
      "correctAnswer": "Rebuild"
    },
    {
      "id": "41",
      "questionnaireId": "9",
      "question": "Which is compile-time type?",
      "options": ["dynamic", "var", "Object", "late"],
      "correctAnswer": "var"
    },
    {
      "id": "42",
      "questionnaireId": "9",
      "question": "dynamic disables:",
      "options": ["Runtime", "Type checking", "Null safety", "Memory"],
      "correctAnswer": "Type checking"
    },
    {
      "id": "43",
      "questionnaireId": "9",
      "question": "final variable:",
      "options": ["Changes", "Single assignment", "Nullable", "Async"],
      "correctAnswer": "Single assignment"
    },
    {
      "id": "44",
      "questionnaireId": "9",
      "question": "const variable:",
      "options": ["Runtime constant", "Compile-time constant", "Mutable", "Nullable"],
      "correctAnswer": "Compile-time constant"
    },
    {
      "id": "45",
      "questionnaireId": "9",
      "question": "List is:",
      "options": ["Key-value", "Ordered collection", "Function", "Class"],
      "correctAnswer": "Ordered collection"
    },
    {
      "id": "46",
      "questionnaireId": "10",
      "question": "Map stores:",
      "options": ["Indexes", "Key-value pairs", "Widgets", "States"],
      "correctAnswer": "Key-value pairs"
    },
    {
      "id": "47",
      "questionnaireId": "10",
      "question": "Which is async container?",
      "options": ["Future", "List", "Map", "Set"],
      "correctAnswer": "Future"
    },
    {
      "id": "48",
      "questionnaireId": "10",
      "question": "Set ensures:",
      "options": ["Duplicates", "Uniqueness", "Order", "Sorting"],
      "correctAnswer": "Uniqueness"
    },
    {
      "id": "49",
      "questionnaireId": "10",
      "question": "Navigator is used for:",
      "options": ["State", "Routing", "Themes", "Async"],
      "correctAnswer": "Routing"
    },
    {
      "id": "50",
      "questionnaireId": "10",
      "question": "Scaffold provides:",
      "options": ["Database", "Basic screen layout", "Network", "State"],
      "correctAnswer": "Basic screen layout"
    }
  ]
  ''';
}
