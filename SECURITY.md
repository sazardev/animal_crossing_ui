# Security Policy

## Supported Versions

Animal Crossing UI is a Flutter UI component library. Security fixes are provided for the latest
published release.

| Version | Supported          |
| ------- | ------------------ |
| 0.5.x   | :white_check_mark: |
| < 0.5   | :x:                |

## Reporting a Vulnerability

Please **do not** report security vulnerabilities through public GitHub issues, discussions, or pull
requests.

Instead, use GitHub's private vulnerability reporting:

1. Go to the [Security Advisories page](https://github.com/sazardev/animal_crossing_ui/security/advisories/new).
2. Click **Report a vulnerability** and fill in the details.

If private reporting is unavailable, email the maintainers at **sazardev@gmail.com** with
`SECURITY` in the subject line.

Please include:

- A description of the vulnerability and its potential impact
- Steps to reproduce or a minimal proof of concept
- Affected package version and Flutter/Dart versions
- Any suggested fix or mitigation, if you have one

## What to Expect

- We aim to acknowledge reports within **3 business days**.
- We will keep you updated while we investigate and prepare a fix.
- If the report is accepted, we will publish a patched release and credit you in the advisory
  unless you prefer to remain anonymous.
- Please give us reasonable time to fix the issue before disclosing it publicly.

## Scope

This policy covers the library source code in `lib/` and the code in this repository. Vulnerabilities
in third-party dependencies (such as `flutter_svg` or the Flutter SDK) should be reported to their
respective maintainers.

Thank you for helping keep the community safe.
