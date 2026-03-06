# Architecture

## Overview

Emniyet360 - Veni ISG is a Flutter application organized around feature modules and a
thin app shell.

Project ownership: **Veni AI** ([veniplatform.com](https://veniplatform.com)).

## Core Layers

1. `lib/app`
   - App bootstrapping
   - Router and navigation shell
   - Theme and global providers
2. `lib/core`
   - Shared constants
   - Shared models
   - Services (API, secure storage, device info)
3. `lib/features`
   - Domain modules (inspection, risk, reporting, permit, compliance, etc.)

## State and Dependency Flow

- `flutter_riverpod` provides global dependency injection and state.
- Services are registered in `lib/app/providers.dart`.
- Feature views consume providers and shared services.

## Navigation

- `go_router` is used as the routing layer.
- Main app navigation uses `StatefulShellRoute.indexedStack`.
- Feature/detail routes are attached as top-level routes.

## Network and Security

- `dio` handles HTTP requests.
- `ApiClient` injects:
  - `X-Device-ID`
  - `X-App-Version`
  - `Authorization: Bearer <token>` (when available)
- Tokens are stored with `flutter_secure_storage`.

## Runtime Configuration

`lib/core/constants/app_config.dart` controls:

- app display name
- API base URL
- demo mode flag

## Quality Gates

The CI workflow enforces:

- Formatting check
- Static analysis
- Test run
