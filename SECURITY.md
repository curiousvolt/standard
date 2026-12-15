# Security Policy

<table>
  <thead>
    <tr>
      <th align="left">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="./assets/icon-tip-dark.svg" />
          <source media="(prefers-color-scheme: light)" srcset="./assets/icon-tip-light.svg" />
          <img alt="" src="./assets/icon-tip-light.svg" width="14" align="absmiddle" />
        </picture>
        &nbsp;Responsible Disclosure
      </th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>
        Please <strong>do not open public GitHub issues</strong> for suspected security vulnerabilities. Report them privately so a patch can be prepared before disclosure.
      </td>
    </tr>
  </tbody>
</table>

---

## Supported Versions

Security patches are actively backported to the latest minor release line:

| Version | Supported | Notes |
| :--- | :---: | :--- |
| `1.4.x` | Yes | Current release — receives security and bug fixes |
| `1.3.x` | No | Upgrade to `1.4.x` |
| `< 1.3` | No | End of life |

---

## Reporting a Vulnerability

1. **Private Advisory (Preferred):** Submit a report via [GitHub Security Advisories](https://github.com/curiousvolt/standard/security/advisories/new).
2. **Include Details:** Provide affected version/commit, reproduction steps or a minimal proof of concept, and potential impact.

### Response Timeline

| Milestone | Target Window |
| :--- | :--- |
| Initial acknowledgment | Within **48 hours** |
| Triage & severity confirmation | Within **5 business days** |
| Patch & coordinated advisory | Within **14–30 days** |

---

## Scope

* **In scope:** Build-time AST sanitization, Markdown/HTML rendering XSS vectors, CLI path traversal, and official packages under `@vellum/*`.
* **Out of scope:** Third-party plugins, user-authored custom scripts, or vulnerabilities requiring local physical access.
