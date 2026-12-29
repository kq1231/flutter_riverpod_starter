---
name: flutter-new-feature
description: Use when adding a feature, a screen with its own data, or a new kind of thing the user can see or change in this Flutter app.
---

# A new feature, start to finish

Work from the inside out, so that each step compiles on the one before it. `lib/src/features/tasks/` is the example to copy from. Each step names the skill with its rules.

1. **Domain** `domain/<thing>.dart`: an immutable class with `const` constructor, and `fromJson`, `toJson`, `copyWith` only where something calls them. Rules such as `titleError` go here. Skip this step when the feature has neither a model nor a rule. (flutter-project-structure)
2. **Data** `data/<things>_repository.dart`: the repository class, its `keepAlive` provider, then one function provider per read. (riverpod-providers)
3. **Generate**: `dart run build_runner build`. Until this has run, every `part` line and `_$` class is an error.
4. **Application**: only if a change needs two repositories. (flutter-project-structure)
5. **Controller** `presentation/<screen>/<screen>_controller.dart`: one method per thing the user can do. Leave it out when the screen only reads. (riverpod-controllers)
6. **Screen** `presentation/<screen>/<screen>_screen.dart`: reads go through `AsyncValueWidget`, failed changes through `showErrorOf`. (flutter-errors-and-loading)
7. **Route**: a value in `AppRoute` and a `GoRoute`. (go-router-routes)
8. **Startup**: if the repository must open something first, await it in `appStartup` in `lib/src/app_startup/app_startup.dart`.
9. **Tests**: the domain rules, and the screen on a fake repository. (flutter-testing)

## Done means all of these pass

```bash
dart run build_runner build
dart format .
flutter analyze
flutter test
```

Commit the `.g.dart` files with the rest. CI generates them again and fails if they differ.

## Mistakes

- Starting from the screen, with made-up data inside the widget. Put the made-up data in the repository; the screen then never changes when the backend arrives.
- Adding `edit`, `delete` or a filter that nobody asked for because the example has it. Copy the shape, not the size.

Source: https://codewithandrea.com/articles/flutter-app-architecture-riverpod-introduction/
