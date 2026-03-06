# Security Policy

## Supported Versions

Security fixes are applied on the `main` branch.

## Reporting a Vulnerability

Please do not open a public issue for security vulnerabilities.

Project owner: **Veni AI** ([veniplatform.com](https://veniplatform.com)).

Use one of these private channels:

1. GitHub: **Security** tab -> **Report a vulnerability**
2. If Security tab is unavailable, open a private maintainer contact first

When reporting, include:

- Affected component/file
- Reproduction steps or PoC
- Impact assessment
- Suggested mitigation (if available)

We aim to acknowledge reports within 72 hours.

## Secrets and Credentials

- Never commit API keys, access tokens, or private keys.
- Use environment variables and local `.env` files.
- `.env` files are ignored by git; keep only `.env.example` in repository.
