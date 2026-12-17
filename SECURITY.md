# Security Policy

## Supported deployment

The production application is hosted at https://court-analitycs.vercel.app/.

## Reporting a vulnerability

Please do not disclose suspected vulnerabilities in public issues, discussions, or social media.

Use GitHub's private vulnerability reporting feature for this repository when it is available. If private reporting is unavailable, contact the repository maintainer privately and include:
- A concise description of the issue and its potential impact.
- Reproduction steps and affected URLs or components.
- Any relevant request/response evidence with credentials, tokens, personal data, and private training data removed.

Do not access, modify, download, or delete other users' data while validating a report. Do not perform denial-of-service testing or destructive testing against production.

## Security principles

- Never commit API keys, access tokens, passwords, service-role keys, or production secrets.
- Browser code may contain only public/publishable keys; privileged keys belong in managed server-side secrets.
- All user-owned database records must be protected by Row Level Security and ownership predicates.
- Storage containing user videos must remain private and owner-scoped.
- New public-schema tables must have explicit least-privilege grants and RLS policies.
- Security-sensitive changes must be reviewed and verified before production release.

## Scope and limitations

This policy describes the reporting process and project security principles. It is not a guarantee that the application is free of vulnerabilities.
