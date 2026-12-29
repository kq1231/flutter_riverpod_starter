---
name: go-router-routes
description: Use when adding a screen's route, navigating, passing an id to a screen, adding bottom tabs, or sending signed-out users to a sign-in screen with GoRouter.
---

# Routing with GoRouter

All routes stand in `lib/src/routing/app_router.dart`, each with a name from the `AppRoute` enum:

```dart
enum AppRoute { tasks, task }
```

```dart
      GoRoute(
        path: '/tasks',
        name: AppRoute.tasks.name,
        builder: (_, _) => const TasksListScreen(),
        routes: [
          GoRoute(
            path: ':id',
            name: AppRoute.task.name,
            builder: (_, state) =>
                TaskScreen(taskId: state.pathParameters['id']!),
          ),
        ],
      ),
```

Navigate by name, never by path:

```dart
          context.goNamed(AppRoute.task.name, pathParameters: {'id': task.id}),
```

- A detail screen is a child route: it gets its back button, and a link to `/tasks/7` opens with the list behind it.
- Pass the id, not the object. The screen reads the object from its provider, so it also works from a link and is never old.
- A fixed path goes before a parameter: `new` before `:id`, or `:id` matches "new".
- `goNamed` for moving inside the app's map. `pushNamed` only when the screen must return a value.

## Sign-in redirect

Give `GoRouter` a `redirect` that reads the session at once from the repository. It must not wait: no `await` for the network in it.

```dart
    redirect: (context, state) {
      final signedIn = ref.read(authRepositoryProvider).currentUserId != null;
      final signingIn = state.matchedLocation == '/sign-in';
      if (!signedIn) return signingIn ? null : '/sign-in';
      return signingIn ? '/tasks' : null;
    },
```

The redirect runs on navigation only, so tell the router when the session changes. `goRouter` is created before startup has finished, so wait for startup before touching a backend:

```dart
  ref.listen(appStartupProvider, fireImmediately: true, (_, next) {
    if (next is! AsyncData) return;
    ref.listen(currentUserIdProvider, (_, _) => router.refresh());
  });
```

`currentUserId` is a getter on the auth repository. `currentUserIdProvider` is a stream of its changes, `keepAlive` because the router is:

```dart
@Riverpod(keepAlive: true)
Stream<String?> currentUserId(Ref ref) =>
    ref.watch(authRepositoryProvider).watchUserId();
```

## Bottom tabs

`StatefulShellRoute.indexedStack` with one `StatefulShellBranch` per tab; each tab's detail screens are child routes, so the bar stays. Move with `shell.goBranch(index, initialLocation: index == shell.currentIndex)`: tapping the open tab returns to its first screen.

## Mistakes

- `ref.watch` in `goRouter`: a new router on every change, and the user is thrown back to the first screen. Use `ref.listen` and `router.refresh()`.
- Returning the current location from `redirect`: it loops. Return null to stay.
- Moving after sign-in from the widget as well as from `redirect`. Leave it to the redirect.

Sources: https://pub.dev/documentation/go_router/latest/topics/Redirection-topic.html and https://codewithandrea.com/articles/robust-app-initialization-riverpod/
