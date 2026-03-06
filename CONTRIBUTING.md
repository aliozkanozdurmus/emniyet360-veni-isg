# Contributing to Emniyet360 - Veni ISG

Thanks for your interest in contributing.

This project is built and maintained by **Veni AI** ([veniplatform.com](https://veniplatform.com)).

## Development Setup

```bash
flutter pub get
flutter run
```

## Branching

- Base branch: `main`
- Create feature/fix branches from `main`
- Keep each pull request focused on one change set

## Commit Style

Use clear, scoped commit messages. Conventional commits are recommended:

- `feat: add permit approval filters`
- `fix: prevent null crash on profile view`
- `docs: improve setup instructions`

## Before Opening a PR

Run the same checks as CI:

```bash
flutter format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

## Pull Request Requirements

- Describe problem and solution clearly
- Link related issue (if exists)
- Include screenshots/videos for UI changes
- Do not include secrets, private keys, or credentials

## Reporting Bugs

Use the bug report issue form and include:

- Steps to reproduce
- Expected vs actual behavior
- Device and OS details

## Code of Conduct

By participating, you agree to follow [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
