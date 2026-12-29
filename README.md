# Flutter Riverpod Starter

A small Flutter app to start new ones from, and the skills that teach AI coding tools to build on it the same way. Both follow [Code with Andrea's Riverpod architecture](https://codewithandrea.com/articles/flutter-app-architecture-riverpod-introduction/), with Riverpod Generator and GoRouter.

The app is a task list kept in memory, so it runs without a backend. It has one of everything: a model with a rule, repositories, a service over two of them, controllers, two screens, startup, errors with "Try again", a light and a dark theme, and tests.

## Start a new app

You need Flutter 3.50 or newer. An Android release build also needs Java 21, which Android Studio brings along.

```bash
git clone https://github.com/kq1231/flutter_riverpod_starter my_app
cd my_app
dart tool/rename.dart com.example.my_app "My App"
flutter pub get
flutter run
```

Then make it yours:

1. Delete the `.git` folder and run `git init`, so that the new app has its own history.
2. Delete `tool/rename.dart` and this section.
3. Build your first feature beside `lib/src/features/tasks/`, then delete `tasks` in `lib/` and `test/`, its routes, and its line in `app_startup.dart`.

Android and iOS are included. Add others with `flutter create --platforms=web .`

## Structure

```
lib/src/
  app_startup/      what must finish before the first screen
  routing/          the router and the names of all routes
  features/<name>/
    presentation/   screens, and controllers for what the user does
    application/    services over several repositories, only where needed
    domain/         models and rules, without Riverpod or a backend
    data/           repositories, the only code that knows the backend
  common_widgets/ constants/ exceptions/
```

To connect a backend, replace the bodies in `tasks_repository.dart`. Nothing outside `data/` changes.

## The skills

| Skill | Answers |
|---|---|
| `flutter-project-structure` | Where does this belong? |
| `flutter-new-feature` | In which order do I build a feature? |
| `riverpod-providers` | Which provider, in the generator's syntax? |
| `riverpod-controllers` | How does a button change data? |
| `go-router-routes` | How do I add, open and protect a screen? |
| `flutter-errors-and-loading` | What does the user see when it loads or fails? |
| `flutter-testing` | What do I test, and with which fakes? |

- **Claude Code** finds them in `.claude/skills/` by itself.
- **Other tools** read `AGENTS.md`, which says when to open which skill. If your tool has a skills folder of its own, copy the folders there.
- **Another project:** copy `.claude/skills/` into it. For all your projects at once, copy the folders into `.claude/skills/` in your home folder. The skills name files of this app, such as `AsyncValueWidget`, so take over `common_widgets/`, `exceptions/` and `test/support/` as well.

## Check it

```bash
dart run build_runner build   # after changing a provider
dart format .
flutter analyze
flutter test
```

GitHub runs the same on every pull request and builds the Android app. The generated `.g.dart` files are committed.
