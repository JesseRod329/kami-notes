# Security Policy

## Supported Versions

`main` is the actively supported branch.

## Reporting a Vulnerability

Please open a private security advisory if possible, or open an issue with
minimal reproduction details and mark it as security-sensitive.

## Security Model

- KAMI NOTES runs with normal user privileges.
- No privileged helper tools are installed.
- No telemetry pipeline is bundled.
- User data persisted by app:
  - `~/Library/Application Support/KAMINotes/note.json`
