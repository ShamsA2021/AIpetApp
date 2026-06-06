# 📝 Todo App - Complete Flutter Application with Local Storage

A beautiful, feature-rich to-do list application built with Flutter and SQLite for persistent local storage.

## ✨ Features

- ✅ **Add, Edit, Delete Tasks** - Full CRUD operations
- 🎯 **Priority Levels** - Low, Medium, High with color coding
- 📂 **Categories** - Work, Personal, Shopping, Health
- 🔍 **Search & Filter** - Find tasks easily
- 📅 **Due Dates** - Track task deadlines
- 💾 **Local Storage** - SQLite database persistence
- 📊 **Statistics** - View progress at a glance
- 🎨 **Beautiful UI** - Material Design 3

## 📱 Screens

1. **Home Screen** - View all tasks with search and filter
2. **Add Todo Screen** - Create new tasks
3. **Edit Todo Screen** - Modify existing tasks

## 📁 Project Structure

```
lib/
├── main.dart
├── models/
│   ├── todo_model.dart
│   └── todo_database.dart
├── providers/
│   └── todo_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── add_todo_screen.dart
│   └── edit_todo_screen.dart
└── widgets/
    ├── todo_card.dart
    └── empty_state.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter 3.0+
- Dart 3.0+
- Android SDK or iOS SDK

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/ShamsA2021/AIpetApp.git
cd TodoApp
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 📚 Architecture

### Models
- **TodoItem** - Data model for tasks
- **TodoDatabase** - SQLite database operations

### Providers
- **TodoProvider** - State management using Provider pattern

### Screens
- **HomeScreen** - Main task list view
- **AddTodoScreen** - Create new tasks
- **EditTodoScreen** - Modify existing tasks

### Widgets
- **TodoCard** - Individual task display
- **EmptyState** - No tasks placeholder

## 💾 Local Storage

The app uses SQLite for persistent local storage:
- All tasks are saved locally
- Data persists between app sessions
- No internet connection required

## 🎨 Customization

### Add New Categories

Edit `lib/widgets/todo_card.dart` and `lib/screens/home_screen.dart`:

```dart
// Add to _getCategoryColor()
case 'newcategory':
  return Colors.newColor;
```

### Change Colors

Modify theme in `lib/main.dart`:

```dart
theme: ThemeData(
  primarySwatch: Colors.yourColor,
  // ...
)
```

## 🔧 Development

### Building for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## 📋 Database Schema

```sql
CREATE TABLE todos(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  description TEXT,
  isCompleted INTEGER DEFAULT 0,
  priority TEXT DEFAULT 'medium',
  category TEXT DEFAULT 'personal',
  createdAt TEXT NOT NULL,
  dueDate TEXT
)
```

## 🚀 Future Enhancements

- [ ] Notifications for due dates
- [ ] Recurring tasks
- [ ] Cloud sync
- [ ] Dark mode
- [ ] Multiple lists
- [ ] Task attachments
- [ ] Voice input
- [ ] Export/Import

## 📄 License

MIT License - feel free to use this project for personal or commercial use.

## 👨‍💻 Author

ShamsA2021

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

**Built with ❤️ using Flutter**
