# Security Policy

## Supported Versions

We release patches for security vulnerabilities. Which versions are eligible for receiving such patches depends on the CVSS v3.0 Rating:

| Version | Supported          |
| ------- | ------------------ |
| 1.0.x   | :white_check_mark: |
| < 1.0   | :x:                |

## Reporting a Vulnerability

Please report (suspected) security vulnerabilities to **[security@example.com](mailto:security@example.com)**. You will receive a response within 48 hours. If the issue is confirmed, we will release a patch as soon as possible depending on complexity but historically within a few days.

## Security Best Practices

1. **Keep dependencies updated**: Regularly update all dependencies to their latest secure versions
2. **Use secure storage**: Never commit secrets, API keys, or credentials to the repository
3. **Validate input**: Always validate and sanitize user input
4. **Use HTTPS**: Always use HTTPS for network communications
5. **Follow principle of least privilege**: Grant minimum necessary permissions
6. **Regular security audits**: Perform regular security audits and penetration testing

## Disclosure Policy

- We follow responsible disclosure practices
- Security vulnerabilities will be disclosed after a patch is available
- We will credit security researchers who responsibly disclose vulnerabilities

## Security Updates

Security updates will be released as:
- Patch versions for critical vulnerabilities
- Minor versions for important security improvements
- Major versions for significant security architecture changes

## Contact

For security-related questions or concerns, please contact:
- Email: security@example.com
- PGP Key: [Add your PGP key fingerprint here]

