# Crafter's Journal

Crafter's Journal is a native iOS companion application designed to help Albion Online players analyze crafting costs, discover profitable crafting opportunities, and make informed decisions based on market data.

The application is published on the App Store and built using SwiftUI with a focus on maintainability, scalability, and testability.

## Features

- Crafting cost and profitability calculations
- Profitable crafting opportunity discovery
- Market data integration with Supabase
- Crafting journal calculations
- Daily production bonus support
- Resource return rate calculations
- Multiple server support (Europe, Americas, Asia)
- Item enchantment and tier selection

## Tech Stack

- Swift
- SwiftUI
- MVVM Architecture
- Supabase
- PostgreSQL
- Swift Concurrency (async/await)
- Observation Framework
- Swift Testing
- Git

## Architecture

The application follows the MVVM architecture, separating presentation, business logic, and data access layers to improve maintainability and testability.

### Design Principles

- Separation of Concerns
- Protocol-Based Dependency Injection
- Repository Pattern
- Observable State Management
- Single Responsibility Principle
- Reusable Components

### Technical Highlights

- Asynchronous data fetching using Swift Concurrency
- Protocol-based services for flexible dependency management
- Local data caching to reduce redundant operations
- State-driven UI with idle, loading, loaded, and error states
- Dedicated models and mappers for item data
- Dependency injection without relying on singletons

## Testing

Unit tests are implemented using the Swift Testing framework.

The testing approach includes:

- ViewModel state validation
- Successful and failed data loading scenarios
- Mock service implementations
- Error handling
- Protocol-based dependency isolation

## Screenshots

## Screenshots

<p align="center">
  <img src="screenshots/opportunities.png" width="22%" />
  <img src="screenshots/list.png" width="22%" />
  <img src="screenshots/craft.png" width="22%" />
  <img src="screenshots/settings.png" width="22%" />
</p>

## App Store

Crafter's Journal is available on the App Store.

[Download on the App Store](https://apps.apple.com/tr/app/crafters-journal/id6811991123?l=tr)

## Disclaimer

Crafter's Journal is an unofficial companion application
for Albion Online and is not affiliated with Sandbox
Interactive GmbH.
