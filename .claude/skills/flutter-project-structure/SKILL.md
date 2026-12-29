---
name: flutter-project-structure
description: Use when deciding where a file, class or piece of logic belongs in this Flutter app, when creating folders, or when a widget, provider or model starts to import something from another layer.
---

# Project structure and layers

Folders follow what the user does (tasks, orders, sign-in), then the layer. A feature is not a screen: the list and the detail screen of tasks are one feature.

```
lib/src/
  app.dart  app_startup/  routing/  common_widgets/  constants/  exceptions/
  features/<feature>/
    presentation/<screen>/   widgets and controllers
    application/             services, only when needed
    domain/                  models and pure rules
    data/                    repositories and the providers that read them
test/                        same folders as lib/
```

| Layer | Holds | May import |
|---|---|---|
| presentation | widgets, controllers | application, data, domain |
| application | a service over several repositories | data, domain |
| domain | immutable models, rules | nothing from Riverpod, Flutter or a backend |
| data | repositories | domain, the backend's package |

## Where logic goes

Take the first line that fits:

1. It needs only values: the model. Example: `Task.titleError`.
2. It needs one repository: a controller calls that repository.
3. It needs two or more repositories: a service in `application/`.

Create `application/` for case 3 only. This one copies to the archive before it deletes, which neither repository could do alone (`features/tasks/application/archive_service.dart`):

```dart
  Future<void> archiveFinished() async {
    final finished = [
      for (final task in await _tasks.fetchTasks())
        if (task.isDone) task,
    ];
    // Copy first: if the second step fails, nothing is lost.
    await _archive.add(finished);
    await _tasks.deleteTasks(finished.map((task) => task.id));
  }
```

## Mistakes

- A repository that returns `Map<String, dynamic>`. It returns models; `fromJson` runs inside it.
- A service that only passes a call on to one repository. Delete it.
- A folder per screen at the top of `features/`. Name the feature first, then the screen inside `presentation/`.
- `package:flutter/material.dart`. Material is its own package now: import `package:material_ui/material_ui.dart`, and never both.

Sources: https://codewithandrea.com/articles/flutter-app-architecture-riverpod-introduction/ and https://codewithandrea.com/articles/flutter-project-structure/
