This is a prototype repository for a Flutter health app.
It is intended to interoperate with native resources to map Health Connect data into the Flutter app.

## Architecture

- MVI
- Use Cubit, not Bloc
- Keep UI decoupled from business logic and data fetching
- UI should only consume state from Cubits and never call repositories or use cases directly

## State And Models

- Use Freezed for state definitions, with sealed or abstract classes in Freezed v3
- Do not use maybeWhen or map
- Use Freezed for immutable data model mapping

## Data And Business Logic

- Put reusable fetching and business logic into use cases and repositories

## Dependency Injection And Navigation

- Use GetIt with Injectable for code generation
- Use GoRouter for navigation

## Code Style

- Follow effective Dart guidelines
- only one statement per try block, and avoid nesting try blocks
- Use async/await for asynchronous code, and avoid using .then() and .catchError
- Avoid using dynamic types, and prefer explicit types for variables and function parameters
- Use const constructors and const widgets where possible to improve performance
- Use descriptive variable and function names to improve readability
- Avoid using global variables and prefer dependency injection for better testability and maintainability

