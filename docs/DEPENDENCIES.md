# Dependencies

The static audit removed unused direct dependencies. Flutter, Provider, GoRouter and Dio remain; Dio supports the previously requested dormant network scaffold and is not used to make app requests. Flutter test and flutter_lints are development dependencies. Exact resolved versions are in `pubspec.lock`. Re-evaluate optional UI and storage packages when a verified feature requires them.
