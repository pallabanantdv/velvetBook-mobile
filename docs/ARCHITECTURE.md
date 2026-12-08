# Architecture

Features follow view → ChangeNotifier view model → repository interface → data source. The debug-only example uses a mock repository and immutable model. Construct view models at route scope; the provider disposes them. Keep BuildContext in views and network calls in repositories/services. Home is a preserved prototype and has not yet been migrated to MVVM.

To add a feature, define immutable models and a repository interface, add a mock implementation, inject it with Provider, implement a ChangeNotifier view model, and compose the view and route. Add unit and widget tests. Replace the mock with a Dio-backed repository behind the same interface when an authorized API contract exists.
