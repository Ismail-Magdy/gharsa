# Gharsa

<img width="1920" height="1080" alt="gharsa-cover" src="https://github.com/user-attachments/assets/6821c2d3-9692-47f3-add4-dcca548854a4" />

Gharsa is an Arabic, right-to-left fresh-produce e-commerce app built with Flutter. It lets users browse groceries and organic produce, save favorites, and place orders through a clean, minimal interface.

## Key Features

- Authentication with Remember Me
- Categories and best sellers
- Debounced product search
- Product details
- Favorites
- Cart and order confirmation
- Profile with local avatar
- About us and contact us
- Notifications
- Real offline connectivity monitoring, checked every 15 seconds

## Tech Stack

- Flutter and Dart
- Clean Architecture
- BLoC / Cubit
- GetIt for dependency injection
- REST API
- SharedPreferences
- Skeletonizer
- CupertinoIcons

## Project Structure

```
lib/
  core/       Shared widgets, theming, routing, networking, DI, helpers
  features/
    <feature>/
      data/           Models, data sources, repository implementations
      domain/         Entities, repository contracts, use cases
      presentation/   Screens, widgets, cubits
```

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/Ismail-Magdy/gharsa.git
   cd gharsa
   ```

2. Create a `.env` file in the project root:

   ```
   BASE_URL=<your API base URL>
   ```

3. Install dependencies and run:

   ```bash
   flutter pub get
   flutter run
   ```
https://github.com/user-attachments/assets/9884ad29-a7bd-4c13-b845-03643654eea0
